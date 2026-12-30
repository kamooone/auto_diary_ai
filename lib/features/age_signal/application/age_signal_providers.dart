import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/age_group.dart';
import '../domain/age_signal_gateway.dart';

/// 年齢の信号の受け取り。起動時に、実際のものに差し替える
final ageSignalGatewayProvider = Provider<AgeSignalGateway>(
  (ref) => const NoAgeSignalGateway(),
);

/// この端末の利用者の、年齢の区分(起動中は同じ値)
final ageGroupProvider = FutureProvider<AgeGroup>(
  (ref) => ref.watch(ageSignalGatewayProvider).fetch(),
);

/// AIの機能(日記を書いてもらう・相談する)を使えるか
///
/// 18歳未満と分かった端末では、使えない(AIの提供元の規約と、未成年の保護のため)。
/// 年齢の区分を受け取るまでと、受け取れないときは、使える
final aiAvailableProvider = Provider<bool>((ref) {
  final group = ref.watch(ageGroupProvider).valueOrNull;
  return group != AgeGroup.teen && group != AgeGroup.under13;
});
