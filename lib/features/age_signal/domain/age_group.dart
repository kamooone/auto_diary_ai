/// OSが教えてくれる年齢の区分(カリフォルニア州のAB 1043などへの対応)
///
/// 信号が来ない・取得できないときは [adultOrUnknown](今までと同じ扱い)
enum AgeGroup {
  /// 18歳以上、または分からない(信号が来ない地域・端末を含む)
  adultOrUnknown,

  /// 13〜17歳。広告を個人に合わせない設定で、使える
  teen,

  /// 13歳未満。使えない
  under13,
}

/// OSが返した年齢の範囲(両端を含む)から、区分を決める
///
/// [upper] がない(null)ときは、18歳以上か、分からない場合なので、[AgeGroup.adultOrUnknown]
AgeGroup ageGroupFromRange({int? lower, int? upper}) {
  if (upper == null) return AgeGroup.adultOrUnknown;
  if (upper <= 12) return AgeGroup.under13;
  if (upper <= 17) return AgeGroup.teen;
  return AgeGroup.adultOrUnknown;
}
