import 'age_group.dart';

/// OS(Apple・Google)から、利用者の年齢の区分を受け取る
abstract class AgeSignalGateway {
  /// 年齢の区分を返す。何度呼んでも、起動中の最初の結果を返す
  ///
  /// 取得できないとき・時間がかかりすぎたときは、[AgeGroup.adultOrUnknown]
  Future<AgeGroup> fetch();
}

/// 年齢の信号を使わない(テストや、対応していない環境)
class NoAgeSignalGateway implements AgeSignalGateway {
  const NoAgeSignalGateway([this.group = AgeGroup.adultOrUnknown]);

  final AgeGroup group;

  @override
  Future<AgeGroup> fetch() async => group;
}
