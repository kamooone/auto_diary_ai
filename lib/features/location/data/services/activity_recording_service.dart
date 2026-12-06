import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:isar_community/isar.dart';
import 'package:permission_handler/permission_handler.dart';
import '../datasources/activity_recorder_datasource.dart';
import '../models/activity_log.dart';

final _recorder = ActivityRecorderDataSource();

// 取り込みが同時に走らないよう、前の取り込みの完了を待つ
Future<void> _importing = Future.value();

const _fetchTimeout = Duration(seconds: 30);

bool get _isSupported => Platform.isAndroid || Platform.isIOS;

/// 身体活動の許可を、これから尋ねられるか
///
/// Android: まだ尋ねていない(または、前に断っただけで、「今後は表示しない」にはしていない)ときだけ true
///          許可済みのときや、「今後は表示しない」にされたとき(OSのダイアログが、もう出ない)は false
/// iOS: まだ一度も尋ねていないときだけ true(iOSは、一度答えると、もうダイアログが出ない)
Future<bool> canAskActivityPermission() async {
  if (!_isSupported) return false;

  try {
    if (Platform.isIOS) return await _recorder.status() == 'notDetermined';

    return (await Permission.activityRecognition.status).isDenied;
  } catch (e) {
    debugPrint('身体活動の許可の状態を調べられませんでした: $e');
    return false;
  }
}

/// 身体活動が許可されているか
Future<bool> hasActivityPermission() async {
  if (!_isSupported) return false;

  try {
    if (Platform.isIOS) return await _recorder.status() == 'authorized';

    return (await Permission.activityRecognition.status).isGranted;
  } catch (e) {
    debugPrint('身体活動の許可の状態を調べられませんでした: $e');
    return false;
  }
}

/// 端末の、このアプリの設定画面を開く(OSのダイアログが出ないときや、許可を外すときに使う)
Future<void> openActivitySettings() async {
  try {
    await openAppSettings();
  } catch (e) {
    debugPrint('端末の設定画面を開けませんでした: $e');
  }
}

/// 身体活動の許可を求める
///
/// iOSは、許可されるまで行動の記録を取り込まない(取り込みのときに、OSがダイアログを出さないように)。
/// そのため、ここで許可されたら、そのまま取り込める
Future<void> requestActivityPermission() async {
  if (!_isSupported) return;

  try {
    if (Platform.isIOS) {
      await _recorder.request();
      return;
    }

    await Permission.activityRecognition.request();
  } catch (e) {
    debugPrint('身体活動の許可を求められませんでした: $e');
  }
}

/// 行動認識(徒歩・自転車・乗り物など)の記録を開始する
///
/// 許可のダイアログは出さない。許可済みのときだけ開始する
///
/// Android: 身体活動が許可されていれば、行動の変化の通知を登録する
/// iOS: 履歴を後から取得するため登録は不要。ここでは何もしない
///      (取り込みは、行動を表示するときに行う。許可は、マップ画面で求める)
Future<void> startActivityRecording(Isar isar) async {
  if (!Platform.isAndroid) return;

  try {
    final status = await Permission.activityRecognition.status;
    if (!status.isGranted) return;

    await _recorder.start();
  } catch (e) {
    debugPrint('行動認識を開始できませんでした: $e');
    return;
  }

  await importRecordedActivities(isar);
}

/// ネイティブ側の行動の記録をIsarへ取り込む
Future<void> importRecordedActivities(Isar isar) {
  if (!_isSupported) return Future.value();

  return _importing = _importing.then((_) async {
    try {
      final latest =
          await isar.activityLogs.where().sortByTimestampDesc().findFirst();

      // ネイティブ側から応答が返らない場合でも、起動やタイムラインの表示を止めない
      final records = await _recorder
          .fetchNew(latest?.timestamp)
          .timeout(_fetchTimeout)
        ..sort((a, b) => a.timestamp.compareTo(b.timestamp));

      // 取り込み済みの記録と、同じ行動が続いているだけの記録は保存しない
      final logs = <ActivityLog>[];
      var lastType = latest?.type;

      for (final record in records) {
        if (latest != null && !record.timestamp.isAfter(latest.timestamp)) {
          continue;
        }
        if (record.type == lastType) continue;

        lastType = record.type;
        logs.add(record);
      }

      if (logs.isNotEmpty) {
        await isar.writeTxn(() async {
          await isar.activityLogs.putAll(logs);
        });
      }

      await _recorder.confirm();
    } catch (e) {
      debugPrint('行動の記録の取り込みに失敗しました: $e');
    }
  });
}
