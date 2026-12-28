import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/pp_mood.dart';

void main() {
  group('the six-question check at its edges', () {
    test('5 asks nothing of her', () {
      final result = ppScoreMood([1, 1, 1, 1, 1, 0]);
      expect(result.total, 5);
      expect(result.band, PpMoodBand.none);
      expect(result.harm, isFalse);
    });

    test('6 asks her to speak to someone soon', () {
      expect(ppScoreMood([1, 1, 1, 1, 2, 0]).band, PpMoodBand.soon);
    });

    test('11 is still soon', () {
      expect(ppScoreMood([2, 2, 2, 2, 3, 0]).band, PpMoodBand.soon);
    });

    test('12 asks her to speak to someone today', () {
      expect(ppScoreMood([3, 3, 2, 2, 2, 0]).band, PpMoodBand.today);
    });

    test('the top of the scale is today', () {
      expect(ppScoreMood([3, 3, 3, 3, 3, 0]).band, PpMoodBand.today);
    });

    test('one thought of harm is today whatever the total says', () {
      final result = ppScoreMood([0, 0, 0, 0, 0, 1]);
      expect(result.total, 1);
      expect(result.band, PpMoodBand.today);
      expect(result.harm, isTrue);
    });

    test('an answer above three is clamped rather than inflating the score', () {
      expect(ppScoreMood([9, 0, 0, 0, 0, 0]).total, 3);
    });
  });

  group('the daily check at its edges', () {
    test('2 asks nothing', () {
      expect(ppScoreDailyMood([1, 1, 0]).band, PpMoodBand.none);
    });

    test('3 is soon', () {
      expect(ppScoreDailyMood([2, 1, 0]).band, PpMoodBand.soon);
    });

    test('5 is still soon', () {
      expect(ppScoreDailyMood([2, 3, 0]).band, PpMoodBand.soon);
    });

    test('6 is today', () {
      expect(ppScoreDailyMood([3, 3, 0]).band, PpMoodBand.today);
    });

    test('harm on the daily check is today even at a total of one', () {
      final result = ppScoreDailyMood([0, 0, 1]);
      expect(result.total, 1);
      expect(result.band, PpMoodBand.today);
      expect(result.harm, isTrue);
    });
  });
}
