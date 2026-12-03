// 掲載画像を作るときの、データの替え玉(gen の元: test/_preview/store_screens_test.dart)
import 'package:auto_diary_ai/features/location/domain/entities/timeline_item.dart';
import 'package:auto_diary_ai/features/location/domain/usecases/get_timeline_by_date_usecase.dart';
import 'package:auto_diary_ai/features/memo/domain/entities/memo.dart';
import 'package:auto_diary_ai/features/memo/domain/repositories/memo_repository.dart';
import 'package:auto_diary_ai/features/plan/application/providers/plan_provider.dart';
import 'package:auto_diary_ai/features/plan/domain/entities/plan_type.dart';
import 'package:auto_diary_ai/features/plan/domain/entities/usage_info.dart';
import 'package:auto_diary_ai/features/plan/domain/repositories/plan_repository.dart';
import 'package:auto_diary_ai/features/plan/domain/repositories/usage_repository.dart';
import 'package:auto_diary_ai/features/share/domain/entities/shared_post.dart';
import 'package:auto_diary_ai/features/share/domain/usecases/get_shared_posts_usecase.dart';
import 'package:auto_diary_ai/features/tutorial/data/tutorial_seen_store.dart';
import 'package:auto_diary_ai/features/setting/presentation/providers/recording_settings_provider.dart';
import 'package:auto_diary_ai/features/x_archive/domain/entities/x_archive_post.dart';
import 'package:auto_diary_ai/features/x_archive/domain/entities/x_archive_post_filter.dart';
import 'package:auto_diary_ai/features/x_archive/domain/repositories/x_archive_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'demo_data.dart';


class FakeXRepo implements XArchiveRepository {
  bool _match(XArchivePost p, XArchivePostFilter f) {
    final jst = p.createdAt.add(const Duration(hours: 9));
    if (f.year != null && jst.year != f.year) return false;
    if (f.month != null && jst.month != f.month) return false;
    if (f.day != null && jst.day != f.day) return false;
    if (f.query.trim().isNotEmpty && !p.text.contains(f.query.trim())) return false;
    return true;
  }

  @override
  Future<int> count() async => xPosts.length;

  @override
  Future<Map<int, int>> countByYear() async {
    final result = <int, int>{};
    for (final p in xPosts) {
      final year = p.createdAt.add(const Duration(hours: 9)).year;
      result[year] = (result[year] ?? 0) + 1;
    }
    return result;
  }

  @override
  Future<int> countMatching(XArchivePostFilter filter) async =>
      xPosts.where((p) => _match(p, filter)).length;

  @override
  Future<List<XArchivePost>> findPage({
    required int offset,
    required int limit,
    XArchivePostFilter filter = XArchivePostFilter.none,
  }) async =>
      xPosts.where((p) => _match(p, filter)).skip(offset).take(limit).toList();

  @override
  Future<int> countOriginals() async => xPosts.length;

  @override
  Future<List<XArchivePost>> findOriginals({required int offset, required int limit}) async =>
      xPosts.skip(offset).take(limit).toList();

  @override
  Future<XArchivePost?> find(String tweetId) async =>
      xPosts.where((p) => p.tweetId == tweetId).firstOrNull;

  @override
  Future<List<XArchivePost>> findBetween(DateTime from, DateTime to) async =>
      xPosts.where((p) => !p.createdAt.isBefore(from) && p.createdAt.isBefore(to)).toList().reversed.toList();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeSeen implements TutorialSeenStore {
  @override
  Future<bool> hasSeen(String id) async => true;
  @override
  Future<void> markSeen(String id) async {}
  @override
  Future<void> clearAll() async {}
}

class FakeUsage implements UsageRepository {
  @override
  Future<UsageInfo?> fetch({PlanType plan = PlanType.free}) async =>
      UsageInfo(usedTokens: 2600, limitTokens: 10000, resetsAt: DateTime(2026, 12, 1));
}

class FakeUsageN extends UsageNotifier {
  @override
  UsageInfo? build() => UsageInfo(usedTokens: 2600, limitTokens: 10000, resetsAt: DateTime(2026, 12, 1));
}

class FakePlan implements PlanRepository {
  @override
  Future<PlanType> load() async => PlanType.free;
  @override
  Future<void> save(PlanType plan) async {}
}

class FakeMemos implements MemoRepository {
  @override
  Future<List<Memo>> findBetween(DateTime start, DateTime end) async => memos;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeTimelineFake implements GetTimelineByDateUseCase {
  @override
  Future<List<TimelineItem>> execute(DateTime date, {bool estimatePlaces = true}) async =>
      stays;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakePostsFake implements GetSharedPostsUseCase {
  @override
  Future<List<SharedPost>> execute(DateTime date) async => posts;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeRecording extends RecordingSettingsNotifier {
  @override
  Future<RecordingSettingsState> build() async => const RecordingSettingsState(
        isSupported: true,
        isEnabled: true,
        isLocationGranted: true,
        isActivityGranted: true,
        isWidgetPinSupported: true,
        isWidgetPinned: false,
      );
}

