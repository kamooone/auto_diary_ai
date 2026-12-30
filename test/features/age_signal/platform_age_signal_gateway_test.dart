import 'dart:async';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:auto_diary_ai/features/age_signal/data/platform_age_signal_gateway.dart';
import 'package:auto_diary_ai/features/age_signal/domain/age_group.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel(PlatformAgeSignalGateway.channelName);
  var calls = 0;

  void answer(Future<Object?> Function() handler) {
    calls = 0;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) {
      calls++;
      return handler();
    });
  }

  PlatformAgeSignalGateway gateway({Duration? timeout, bool supported = true}) =>
      PlatformAgeSignalGateway(
        channel: channel,
        timeout: timeout ?? const Duration(seconds: 3),
        isSupportedPlatform: supported,
      );

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('13歳未満の範囲が返ったら、13歳未満', () async {
    answer(() async => {'lower': 0, 'upper': 12});
    expect(await gateway().fetch(), AgeGroup.under13);
  });

  test('13〜15歳の範囲が返ったら、13〜17歳の扱い', () async {
    answer(() async => {'lower': 13, 'upper': 15});
    expect(await gateway().fetch(), AgeGroup.teen);
  });

  test('18歳以上(上の年齢がない)なら、今までどおり', () async {
    answer(() async => {'lower': 18, 'upper': null});
    expect(await gateway().fetch(), AgeGroup.adultOrUnknown);
  });

  test('信号がない(null)なら、今までどおり', () async {
    answer(() async => null);
    expect(await gateway().fetch(), AgeGroup.adultOrUnknown);
  });

  test('受け取りに失敗したら、今までどおり', () async {
    answer(() async => throw PlatformException(code: 'error'));
    expect(await gateway().fetch(), AgeGroup.adultOrUnknown);
  });

  test('まだ実装がない環境(MissingPluginException)でも、今までどおり', () async {
    answer(() async => throw MissingPluginException());
    expect(await gateway().fetch(), AgeGroup.adultOrUnknown);
  });

  test('時間がかかりすぎたら、今までどおり', () async {
    answer(() => Completer<Object?>().future);
    final result = await gateway(timeout: const Duration(milliseconds: 50)).fetch();
    expect(result, AgeGroup.adultOrUnknown);
  });

  test('対応していない環境では、OSに聞かない', () async {
    answer(() async => {'lower': 0, 'upper': 12});
    expect(await gateway(supported: false).fetch(), AgeGroup.adultOrUnknown);
    expect(calls, 0);
  });

  test('何度呼んでも、OSに聞くのは1回', () async {
    answer(() async => {'lower': 13, 'upper': 15});
    final target = gateway();
    await target.fetch();
    await target.fetch();
    expect(calls, 1);
  });
}
