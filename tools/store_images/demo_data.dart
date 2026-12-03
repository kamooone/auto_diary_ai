// 掲載画像に出す見本のデータ。文章は texts.dart。個人情報なし
import 'package:auto_diary_ai/features/diary/domain/entities/diary.dart';
import 'package:auto_diary_ai/features/diary_create/domain/entities/photo.dart';
import 'package:auto_diary_ai/features/location/domain/entities/timeline_item.dart';
import 'package:auto_diary_ai/features/location/domain/entities/transport_mode.dart';
import 'package:auto_diary_ai/features/memo/domain/entities/memo.dart';
import 'package:auto_diary_ai/features/share/domain/entities/shared_post.dart';
import 'package:auto_diary_ai/features/x_archive/domain/entities/x_archive_post.dart';

import 'texts.dart';

/// 今作っている言語の文章
late StoreTexts texts;

XArchivePost _x(String id, String text, DateTime at, [List<String> photos = const []]) => XArchivePost(
      tweetId: id,
      text: text,
      createdAt: at,
      kind: XArchivePostKind.post,
      imageFileNames: [for (final p in photos) '$p.jpg'],
      imageAspectRatios: [for (final _ in photos) 1],
      photoIds: photos,
    );

// 日時は UTC(画面では日本時間で出る)
List<XArchivePost> get xPosts => <XArchivePost>[
  _x('1', texts.x[0], DateTime.utc(2026, 11, 22, 1, 12), ['bread', 'coffee']),
  _x('2', texts.x[1], DateTime.utc(2026, 11, 20, 8, 3), ['sunset']),
  _x('3', texts.x[2], DateTime.utc(2026, 11, 17, 22, 41)),
  _x('4', texts.x[3], DateTime.utc(2026, 11, 15, 5, 20)),
  _x('5', texts.x[4], DateTime.utc(2025, 11, 20, 5, 25), ['coffee', 'book']),
  _x('6', texts.x[5], DateTime.utc(2024, 11, 20, 11, 40)),
  _x('7', texts.x[6], DateTime.utc(2023, 11, 20, 3, 10), ['autumn']),
];

List<Memo> get memos => [
  Memo(text: texts.memos[0], createdAt: DateTime(2026, 11, 20, 9, 30), photoIds: const ['autumn']),
  Memo(text: texts.memos[1], createdAt: DateTime(2026, 11, 20, 12, 20), photoIds: const ['coffee', 'book']),
  Memo(text: texts.memos[2], createdAt: DateTime(2026, 11, 15, 21, 5)),
  Memo(text: texts.memos[3], createdAt: DateTime(2026, 11, 15, 8, 30)),
];

Diary _diary(int day, String title, {bool ai = false, String? photo}) => Diary(
      id: day,
      date: DateTime(2026, 11, day, 9),
      title: title,
      content: '',
      isAiGenerated: ai,
      photoIds: photo == null ? const [] : [photo],
      createdAt: DateTime(2026, 11, day, 9),
    );

List<Diary> get diaries => [
  _diary(20, texts.diaries[0], ai: true, photo: 'autumn'),
  _diary(19, texts.diaries[1], ai: true, photo: 'bread'),
  _diary(18, texts.diaries[2]),
  _diary(17, texts.diaries[3], ai: true, photo: 'lunch'),
  _diary(16, texts.diaries[4], photo: 'book'),
  _diary(15, texts.diaries[5], ai: true, photo: 'green'),
  _diary(14, texts.diaries[6], photo: 'bokeh'),
  _diary(12, texts.diaries[7], ai: true, photo: 'coffee'),
  _diary(10, texts.diaries[8]),
  _diary(8, texts.diaries[9], ai: true, photo: 'green'),
  _diary(5, texts.diaries[10]),
  _diary(3, texts.diaries[11], ai: true, photo: 'book'),
];

final day = DateTime(2026, 11, 20);

List<TimelineItem> get stays => <TimelineItem>[
  Stay(start: DateTime(2026, 11, 20, 0, 1), end: DateTime(2026, 11, 20, 8, 59), latitude: 35.72, longitude: 139.70, placeName: texts.places[0], isPlaceNameEdited: true),
  Move(start: DateTime(2026, 11, 20, 8, 59), end: DateTime(2026, 11, 20, 9, 21), distanceMeters: 1800, transport: TransportMode.walk),
  Stay(start: DateTime(2026, 11, 20, 9, 21), end: DateTime(2026, 11, 20, 11, 30), latitude: 35.71, longitude: 139.69, placeName: texts.places[1], estimatedPlaceName: texts.places[1]),
];

List<Photo> get photos => [
  Photo(id: 'autumn', createdAt: DateTime(2026, 11, 20, 9, 10), width: 800, height: 800),
  Photo(id: 'coffee', createdAt: DateTime(2026, 11, 20, 10, 5), width: 800, height: 800),
  Photo(id: 'bread', createdAt: DateTime(2026, 11, 20, 12, 30), width: 800, height: 800),
];

List<SharedPost> get posts => [
  SharedPost(url: 'https://x.com/example/status/1', text: texts.shared[0], receivedAt: DateTime(2026, 11, 20, 9, 40)),
  SharedPost(url: 'https://x.com/example/status/2', text: texts.shared[1], receivedAt: DateTime(2026, 11, 20, 12, 40)),
];

String get resultTitle => texts.title;
String get resultBody => texts.body.join('\n\n');
