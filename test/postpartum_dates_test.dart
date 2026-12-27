import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/pp_baby.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/postpartum_models.dart';

void main() {
  group('the day of the forty', () {
    final birth = DateTime(2026, 3, 1);

    test('the day of the birth is day one', () {
      expect(ppDayNumber(birthDate: birth, now: DateTime(2026, 3, 1, 23, 59)), 1);
    });

    test('the day after is day two, whatever the hour', () {
      expect(ppDayNumber(birthDate: birth, now: DateTime(2026, 3, 2, 0, 1)), 2);
      expect(ppDayNumber(birthDate: birth, now: DateTime(2026, 3, 2, 23, 59)), 2);
    });

    test('the fortieth day is day forty, and the next is forty-one', () {
      expect(ppDayNumber(birthDate: birth, now: DateTime(2026, 4, 9)), 40);
      expect(ppDayNumber(birthDate: birth, now: DateTime(2026, 4, 10)), 41);
    });

    test('a birth date still ahead is a negative day, not day one', () {
      expect(ppDayNumber(birthDate: birth, now: DateTime(2026, 2, 27)), -1);
      expect(ppDayNumber(birthDate: birth, now: DateTime(2026, 2, 28)), 0);
    });

    test('the week after the birth runs 1 to 12 and does not go to 13', () {
      expect(ppWeekNumber(0), 1);
      expect(ppWeekNumber(6), 1);
      expect(ppWeekNumber(7), 2);
      expect(ppWeekNumber(41), 6);
      expect(ppWeekNumber(84), 12);
      expect(ppWeekNumber(200), 12);
      expect(ppWeekNumber(-1), 0);
    });
  });

  group('date arithmetic', () {
    test('a day added keeps the calendar date across a clock change', () {
      // British Summer Time begins on 29 March 2026. Adding 24 hours to a
      // local DateTime lands at 23:00 the same day; the calendar arithmetic
      // must not.
      final before = DateTime(2026, 3, 28);
      expect(ppAddDays(before, 1), DateTime(2026, 3, 29));
      expect(ppAddDays(before, 2), DateTime(2026, 3, 30));
      expect(ppAddDays(before, 1).hour, 0);
    });

    test('eight weeks after the birth is 56 days later', () {
      final birth = DateTime(2026, 12, 1);
      expect(ppAddDays(birth, 56), DateTime(2027, 1, 26));
    });

    test('a month end rolls over rather than clamping', () {
      expect(ppAddDays(DateTime(2026, 1, 31), 1), DateTime(2026, 2, 1));
      expect(ppAddDays(DateTime(2026, 12, 31), 1), DateTime(2027, 1, 1));
    });
  });

  group('appointments from the birth date', () {
    final birth = DateTime(2026, 6, 10);

    test('the heel prick window is day 5 to day 8', () {
      final heel = ppEnglandAppointments.firstWhere((a) => a.id == 'heel_prick');
      expect(heel.opensOn(birth), DateTime(2026, 6, 15));
      expect(heel.closesOn(birth), DateTime(2026, 6, 18));
    });

    test('the six-week check opens at 42 days and closes at 56', () {
      final check = ppEnglandAppointments.firstWhere((a) => a.id == 'six_week_baby');
      expect(check.opensOn(birth), DateTime(2026, 7, 22));
      expect(check.closesOn(birth), DateTime(2026, 8, 5));
    });

    test('the status is decided at the edges of the window', () {
      final heel = ppEnglandAppointments.firstWhere((a) => a.id == 'heel_prick');
      expect(ppWhenFor(heel, birth, DateTime(2026, 6, 14)), PpWhen.coming);
      expect(ppWhenFor(heel, birth, DateTime(2026, 6, 15)), PpWhen.now);
      expect(ppWhenFor(heel, birth, DateTime(2026, 6, 18)), PpWhen.now);
      expect(ppWhenFor(heel, birth, DateTime(2026, 6, 19)), PpWhen.passed);
    });

    test('the first vaccination falls on the day the baby is 56 days old', () {
      final first = ppEnglandVaccines.first;
      expect(first.dueOn(birth), DateTime(2026, 8, 5));
      expect(ppWhenForVaccine(first, birth, DateTime(2026, 8, 5)), PpWhen.now);
      expect(ppWhenForVaccine(first, birth, DateTime(2026, 8, 4)), PpWhen.coming);
      expect(ppWhenForVaccine(first, birth, DateTime(2026, 8, 6)), PpWhen.passed);
    });
  });
}
