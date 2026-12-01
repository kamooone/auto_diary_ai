import '../../../../core/language/app_language.dart';
import '../../../../core/logging/app_log.dart';
import '../../../ai/domain/entities/ai_message_request.dart';
import '../../../ai/domain/exceptions/ai_exception.dart';
import '../../../ai/domain/repositories/ai_repository.dart';
import '../../../plan/domain/entities/plan_type.dart';
import '../../../location/domain/entities/timeline_item.dart';
import '../../../memo/domain/entities/memo.dart';
import '../../../share/domain/entities/shared_post.dart';
import '../entities/generated_diary.dart';
import '../entities/photo.dart';
import '../repositories/photo_repository.dart';
import '../services/generated_diary_parser.dart';
import '../services/jpeg_size.dart';
import '../entities/diary_style.dart';
import '../services/prompt_spec.dart';
import '../services/timeline_text.dart';

class GenerateDiaryUseCase {
  final AiRepository _aiRepository;
  final PhotoRepository _photoRepository;

  // AIに書いてもらう言語(アプリの言語。送るたびに読む)
  final AppLanguage Function() _language;

  final GeneratedDiaryParser _parser = GeneratedDiaryParser();

  GenerateDiaryUseCase({
    required AiRepository aiRepository,
    required PhotoRepository photoRepository,
    AppLanguage Function()? language,
  }) : _aiRepository = aiRepository,
       _photoRepository = photoRepository,
       _language = language ?? (() => AppLanguage.ja);

  // 送信する画像の長辺サイズ(px)とJPEG品質
  static const _maxImageSide = 1024;
  static const _jpegQuality = 80;

  /// ユーザーが選んだ情報をもとに日記を生成する
  ///
  /// [diaryDate]は日記の日付(何月何日の日記か)
  /// [startDate]と[endDate]は、AIに渡す情報の期間(1日分の場合は同じ日)
  /// [note]はユーザーがAIに追加で伝えたい内容(なければ空文字)
  Future<GeneratedDiary> execute({
    required String note,
    required DateTime diaryDate,
    required DateTime startDate,
    required DateTime endDate,
    required List<Photo> photos,
    required List<TimelineItem> timeline,
    Set<TimelineItem> timelineAddressStays = const {},
    required List<SharedPost> posts,
    List<Memo> memos = const [],
    PlanType plan = PlanType.free,
    DiaryStyle style = DiaryStyle.diary,
    String customInstruction = '',
    int lengthChars = 0,
  }) async {
    // 撮影時刻順に並べる(選んだ写真は、枚数に関係なくすべて送る)
    final candidates = [...photos]
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));

    // 縮小したJPEGに変換する(取得できなかった写真は送らない)
    final sentPhotos = <Photo>[];
    final images = <AiImage>[];
    for (final photo in candidates) {
      final bytes = await AppLog.measure(
        '写真',
        '縮小 ${photo.id}',
        () => _photoRepository.getJpeg(
          photo,
          maxSide: _maxImageSide,
          quality: _jpegQuality,
        ),
      );

      if (bytes != null) {
        // 送る画像の大きさ(トークンの数と見比べるため)
        AppLog.add(
          '写真',
          '送る画像 ${photo.id}: ${JpegSize.parse(bytes) ?? '不明'} '
              '${bytes.length}バイト (元 ${photo.width}x${photo.height})',
        );

        sentPhotos.add(photo);
        images.add(AiImage(bytes: bytes, contentType: 'image/jpeg'));
      }
    }

    final language = _language();

    // 位置情報は「滞在した場所」と「移動」に要約して渡す
    final timelineText = TimelineText.format(
      timeline,
      addressStays: timelineAddressStays,
      language: language,
    );

    final postText = posts
        .map((e) => "${e.receivedAt}\n${e.text}\n${e.url}")
        .join("\n\n");

    // 指示の文章と組み立ては、サーバーが持つ。アプリは、材料と設定だけを送る
    final request = AiMessageRequest(
      plan: plan,
      prompt: PromptSpec.diary(
        style: style,
        customInstruction: customInstruction,
        lengthChars: lengthChars,
        diaryDate: diaryDate,
        startDate: startDate,
        endDate: endDate,
        note: note,
        timelineText: timelineText,
        postsText: postText,
        memos: memos,
        // 送った写真の撮影日時(画像と同じ順)。複数日のとき、どの日の写真か分かるようにする
        photoTimes: [for (final p in sentPhotos) p.createdAt],
        language: language,
      ),
      images: images,
    );
    final reply = await _aiRepository.sendMessage(request);

    // 回答をタイトルと本文に分ける
    final diary = _parser.parse(reply.answer);

    // 本文が空のときは、空の日記を出さずに、失敗として扱う(画面から、やり直せる)
    if (diary.content.trim().isEmpty) throw AiEmptyDiaryException(reply.usage);

    return GeneratedDiary(
      title: diary.title,
      content: diary.content,
      usage: reply.usage,
      modelName: reply.modelName,
    );
  }
}
