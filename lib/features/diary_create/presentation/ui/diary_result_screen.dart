import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/widgets/app_buttons.dart';
import '../../../../common/widgets/app_card.dart';
import '../../../../common/widgets/app_tag.dart';
import '../../../../common/widgets/app_text_field.dart';
import '../../../../common/widgets/confirm_dialog.dart';
import '../../../ads/application/ads_provider.dart';
import '../../../ai/application/providers/ai_model_provider.dart';
import '../../domain/services/diary_copy_text.dart';
import '../providers/diary_create_provider.dart';
import '../viewmodel/diary_create_view_model.dart';
import 'widgets/generation_progress.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';

/// AIが書いた日記を確認・修正して保存する画面
class DiaryResultScreen extends ConsumerStatefulWidget {
  const DiaryResultScreen({super.key});

  @override
  ConsumerState<DiaryResultScreen> createState() => _DiaryResultScreenState();
}

class _DiaryResultScreenState extends ConsumerState<DiaryResultScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  // 書き終えたあと、ゲージを100%まで満たしている間(満たし終えたら、確認画面にする)
  var _isFinishing = false;

  // 保存してから、ホームに戻るまでの間(広告を待つ間に、もう一度保存されるのを防ぐ)
  var _isSaving = false;

  @override
  void initState() {
    super.initState();

    // すでに書き上がっている場合は、その内容を表示する
    final state = ref.read(diaryCreateProvider);
    if (_isCompleted(state)) {
      _showGenerated(state);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  bool _isCompleted(DiaryCreateState state) {
    return !state.isLoading &&
        state.errorMessage == null &&
        state.generatedDiary.isNotEmpty;
  }

  void _showGenerated(DiaryCreateState state) {
    _titleController.text = state.generatedTitle;
    _contentController.text = state.generatedDiary;
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(diaryCreateProvider);

    // AIが書き終えたら、修正できるよう入力欄に反映する
    ref.listen(diaryCreateProvider, (previous, next) {
      if (previous?.isLoading == true && _isCompleted(next)) {
        _showGenerated(next);
        setState(() => _isFinishing = true);
      }
    });

    final isCompleted = _isCompleted(state) && !_isFinishing;

    // AIが書き終えて、まだ保存していないあいだは、戻る前に確認する
    // (間違って戻って、せっかく書いてもらった日記が消えるのを防ぐ)
    final needsConfirmToLeave = state.generatedByAi && _isCompleted(state);

    return PopScope(
      canPop: !needsConfirmToLeave,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        final leave = await _confirmLeave(context);
        if (leave == true && context.mounted) Navigator.of(context).pop();
      },
      child: _buildScaffold(context, state, isCompleted),
    );
  }

  // AppBarの戻るボタンも、端末の戻るボタンも、ここを通る
  Future<bool?> _confirmLeave(BuildContext context) {
    return showConfirmDialog(
      context,
      icon: Icons.arrow_back,
      title: context.l10n.rsBackTitle,
      message: context.l10n.rsBackMessage,
      cancelLabel: context.l10n.rsStay,
      confirmLabel: context.l10n.commonBack,
    );
  }

  Widget _buildScaffold(
    BuildContext context,
    DiaryCreateState state,
    bool isCompleted,
  ) {
    return Scaffold(
      appBar: AppBar(title: Text(state.generatedByAi ? context.l10n.rsCheckAi : context.l10n.rsCheck)),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
        child: _buildBody(context, state),
      ),
      // ボタンは、画面の下に固定する(本文が長くても、いつでも押せる)
      bottomNavigationBar: isCompleted
          ? Container(
              decoration: const BoxDecoration(
                color: AppColors.white,
                border: Border(top: BorderSide(color: AppColors.line)),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  // 本文が空の日記は保存できない
                  child: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _contentController,
                    builder: (context, value, child) {
                      final isEmpty = value.text.trim().isEmpty;

                      return Row(
                        children: [
                          // ほかのAIなどで修正するために、書かれた内容をコピーできる
                          Expanded(
                            flex: 2,
                            child: SizedBox(
                              height: 52,
                              child: SecondaryButton(
                                icon: Icons.copy,
                                label: context.l10n.rsCopy,
                                onPressed: isEmpty ? null : _copy,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            flex: 3,
                            child: PrimaryButton(
                              icon: Icons.save_outlined,
                              label: context.l10n.rsSave,
                              onPressed: isEmpty || _isSaving ? null : _save,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            )
          : null,
    );
  }

  // 修正した内容も含めて、今の入力欄のタイトルと本文をコピーする
  Future<void> _copy() async {
    final messenger = ScaffoldMessenger.of(context);
    final copiedText = context.l10n.rsCopied;

    await Clipboard.setData(
      ClipboardData(
        text: DiaryCopyText.format(
          title: _titleController.text,
          content: _contentController.text,
        ),
      ),
    );

    messenger.showSnackBar(SnackBar(content: Text(copiedText)));
  }

  Future<void> _save() async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final l10n = context.l10n;

    final viewModel = ref.read(diaryCreateProvider.notifier);
    final adPolicy = ref.read(adPolicyProvider);
    final usedTokens = ref.read(diaryCreateProvider).generatedTokens;

    setState(() => _isSaving = true);

    final saved = await viewModel.saveGeneratedDiary(
      title: _titleController.text,
      content: _contentController.text,
    );

    if (saved) {
      // 保存が終わってから、広告を出す(広告の途中でアプリを閉じても、日記は残る)
      await adPolicy.afterSave(usedTokens: usedTokens);
    } else if (mounted) {
      setState(() => _isSaving = false);
    }

    messenger.showSnackBar(
      SnackBar(content: Text(saved ? l10n.dcSaved : l10n.commonSaveFailed)),
    );

    // 保存できたら、入力画面も閉じてホームに戻る
    if (saved) {
      // 次に日記を作るときに、前回の選択が残らないよう初期状態に戻す
      viewModel.resetAfterSave();
      navigator.popUntil((route) => route.isFirst);
    }
  }

  Widget _buildBody(BuildContext context, DiaryCreateState state) {
    // 書き終えたあとも、ゲージを100%まで満たすあいだは、作成中の表示にする
    if (state.isLoading || _isFinishing) {
      return GenerationProgress(
        expectedSeconds: state.expectedSeconds,
        // AIを使うときは、使っているAIの名前(Gemini・GPT)を出す
        // (実際のモデルの名前は、書き上がったあとに、サーバーが返したものを出す)
        modelName: state.generatedByAi ? ref.read(aiModelProvider).label : null,
        isDone: !state.isLoading,
        onFinished: () {
          if (mounted) setState(() => _isFinishing = false);
        },
      );
    }

    final errorMessage = state.errorMessage;
    if (errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              errorMessage,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(context.l10n.rsBackToInput),
            ),
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.only(bottom: AppSizes.space24),
      children: [
        // お知らせ(使用したモデルは、小さな札で)
        AppCard(
          padding: const EdgeInsets.all(AppSizes.space16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.pink,
                ),
                child: Icon(
                  state.generatedByAi
                      ? Icons.auto_awesome
                      : Icons.menu_book_outlined,
                  size: 20,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(width: AppSizes.space12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        state.generatedByAi
                            ? context.l10n.rsAiNote
                            : context.l10n.rsJoinNote,
                        style: const TextStyle(
                          fontSize: 15,
                          height: 1.6,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                    // 使用したモデル(AIを使わないときや、分からないときは出さない)
                    if (state.generatedByAi && state.generatedModel.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: AppSizes.space8),
                        child: AppTag(state.generatedModel),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSizes.space24),
        AppTextField(label: context.l10n.diaryTitleLabel, controller: _titleController, bold: true),
        const SizedBox(height: AppSizes.space24),
        // 本文(項目名の右に、文字数)
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.space4,
            0,
            AppSizes.space4,
            AppSizes.space8,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  context.l10n.diaryBodyLabel,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.52,
                    color: AppColors.textSub,
                  ),
                ),
              ),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _contentController,
                builder: (context, value, child) => Text(
                  context.language.countsChars
                      ? context.l10n.rsCharCount(value.text.characters.length)
                      : context.l10n.rsWordCount(
                          RegExp(r'\S+').allMatches(value.text).length,
                        ),
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSub,
                  ),
                ),
              ),
            ],
          ),
        ),
        TextField(
          controller: _contentController,
          keyboardType: TextInputType.multiline,
          minLines: 10,
          maxLines: null,
          style: const TextStyle(
            fontSize: 15,
            height: 1.9,
            color: AppColors.text,
          ),
          decoration: const InputDecoration(
            contentPadding: EdgeInsets.all(AppSizes.space16),
          ),
        ),
      ],
    );
  }
}
