import 'package:flutter_test/flutter_test.dart';
import 'package:auto_diary_ai/features/age_signal/domain/age_group.dart';

void main() {
  group('ageGroupFromRange', () {
    test('上の年齢がないとき(18歳以上・分からない)は、今までどおり', () {
      expect(ageGroupFromRange(lower: 18, upper: null), AgeGroup.adultOrUnknown);
      expect(ageGroupFromRange(), AgeGroup.adultOrUnknown);
    });

    test('13歳未満(0〜12歳)は、使えない', () {
      expect(ageGroupFromRange(lower: 0, upper: 12), AgeGroup.under13);
      expect(ageGroupFromRange(lower: 0, upper: 9), AgeGroup.under13);
    });

    test('13〜17歳は、広告を個人に合わせない設定で使える', () {
      expect(ageGroupFromRange(lower: 13, upper: 15), AgeGroup.teen);
      expect(ageGroupFromRange(lower: 16, upper: 17), AgeGroup.teen);
      expect(ageGroupFromRange(lower: 13, upper: 17), AgeGroup.teen);
    });

    test('上の年齢が18以上のときは、今までどおり', () {
      expect(ageGroupFromRange(lower: 18, upper: 18), AgeGroup.adultOrUnknown);
      expect(ageGroupFromRange(lower: 0, upper: 20), AgeGroup.adultOrUnknown);
    });
  });
}
