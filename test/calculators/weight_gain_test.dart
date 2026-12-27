import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/calculators/weight_gain_calculator.dart';

void main() {
  // 165 cm, so a BMI of 18.5 is 50.4 kg, 25 is 68.1 kg and 30 is 81.7 kg.
  const height = 165.0;

  group('the BMI group at each edge', () {
    test('18.5 is the line between underweight and normal weight', () {
      expect(bmiCategoryFor(18.4), BmiCategory.underweight);
      expect(bmiCategoryFor(18.5), BmiCategory.normal);
      expect(
        gainPlanFor(weightKg: 50.3, heightCm: height).category,
        BmiCategory.underweight,
        reason: '50.3 kg at 165 cm is a BMI of 18.48',
      );
      expect(
        gainPlanFor(weightKg: 50.4, heightCm: height).category,
        BmiCategory.normal,
        reason: '50.4 kg at 165 cm is a BMI of 18.51',
      );
    });

    test('25 is the line between normal weight and overweight', () {
      expect(bmiCategoryFor(24.9), BmiCategory.normal);
      expect(bmiCategoryFor(25.0), BmiCategory.overweight);
      expect(
        gainPlanFor(weightKg: 68.0, heightCm: height).category,
        BmiCategory.normal,
      );
      expect(
        gainPlanFor(weightKg: 68.1, heightCm: height).category,
        BmiCategory.overweight,
      );
    });

    test('30 is the line between overweight and obesity', () {
      expect(bmiCategoryFor(29.9), BmiCategory.overweight);
      expect(bmiCategoryFor(30.0), BmiCategory.obese);
      expect(
        gainPlanFor(weightKg: 81.6, heightCm: height).category,
        BmiCategory.overweight,
      );
      expect(
        gainPlanFor(weightKg: 81.7, heightCm: height).category,
        BmiCategory.obese,
      );
    });
  });

  group('the IOM 2009 ranges', () {
    test('every group carries its own total and weekly range', () {
      final under = gainPlanFor(weightKg: 45, heightCm: height);
      expect(under.total.low, 12.5);
      expect(under.total.high, 18);
      expect(under.weekly.low, 0.44);
      expect(under.weekly.high, 0.58);

      final normal = gainPlanFor(weightKg: 60, heightCm: height);
      expect(normal.total.low, 11.5);
      expect(normal.total.high, 16);
      expect(normal.weekly.low, 0.35);
      expect(normal.weekly.high, 0.50);

      final over = gainPlanFor(weightKg: 75, heightCm: height);
      expect(over.total.low, 7);
      expect(over.total.high, 11.5);
      expect(over.weekly.low, 0.23);
      expect(over.weekly.high, 0.33);

      final obese = gainPlanFor(weightKg: 90, heightCm: height);
      expect(obese.total.low, 5);
      expect(obese.total.high, 9);
      expect(obese.weekly.low, 0.17);
      expect(obese.weekly.high, 0.27);
    });

    test('the first trimester is the same 0.5 to 2 kg in every group', () {
      for (final weight in [45.0, 60.0, 75.0, 90.0]) {
        final plan = gainPlanFor(weightKg: weight, heightCm: height);
        final at13 = plan.rangeAt(13);
        expect(at13.low, 0.5);
        expect(at13.high, 2.0);
      }
    });

    test('after week 13 the range grows by the weekly rate', () {
      final normal = gainPlanFor(weightKg: 60, heightCm: height);
      final at20 = normal.rangeAt(20);
      expect(at20.low, closeTo(0.5 + 0.35 * 7, 0.0001));
      expect(at20.high, closeTo(2.0 + 0.50 * 7, 0.0001));

      final at40 = normal.rangeAt(40);
      expect(at40.low, closeTo(9.95, 0.0001));
      expect(at40.high, closeTo(15.5, 0.0001));
    });

    test('a week before the first trimester ends is still the flat range', () {
      final obese = gainPlanFor(weightKg: 90, heightCm: height);
      expect(obese.rangeAt(0).low, 0.5);
      expect(obese.rangeAt(6).high, 2.0);
      expect(obese.rangeAt(13).high, 2.0);
      expect(obese.rangeAt(14).high, closeTo(2.27, 0.0001));
    });
  });

  group('where she is against the range', () {
    final plan = gainPlanFor(weightKg: 60, heightCm: height);
    final range = plan.rangeAt(20);

    test('inside the range, at the low edge and at the high edge', () {
      expect(verdictFor(gainKg: range.low, range: range), GainVerdict.within);
      expect(verdictFor(gainKg: range.high, range: range), GainVerdict.within);
      expect(
        verdictFor(gainKg: (range.low + range.high) / 2, range: range),
        GainVerdict.within,
      );
    });

    test('a tenth of a kilogram either side of the edges is outside', () {
      expect(
        verdictFor(gainKg: range.low - 0.1, range: range),
        GainVerdict.below,
      );
      expect(
        verdictFor(gainKg: range.high + 0.1, range: range),
        GainVerdict.above,
      );
    });

    test('no gain at all at week 20 is below the range, not inside it', () {
      expect(verdictFor(gainKg: 0, range: range), GainVerdict.below);
    });
  });

  test('the range is written with its unit in both languages', () {
    final normal = gainPlanFor(weightKg: 60, heightCm: height);
    expect(normal.total.label('en'), '11.5 to 16 kg');
    expect(normal.total.label('ar'), 'من 11.5 إلى 16 كغم');
  });
}
