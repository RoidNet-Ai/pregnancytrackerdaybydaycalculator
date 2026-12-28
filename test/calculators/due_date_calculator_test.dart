import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/calculators/due_date_calculator.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/calculators/gestation_math.dart';

void main() {
  group('the due date from the first day of the last period', () {
    test('a 28-day cycle is 280 days, the rule the rest of the app counts with',
        () {
      expect(
        dueDateFrom(DueDateInput.lastPeriod, DateTime(2026, 1, 1)),
        DateTime(2026, 10, 8),
      );
    });

    test('a 35-day cycle moves the date a week later, not a day', () {
      // 280 days assumes ovulation on day 14. A 35-day cycle ovulates about a
      // week later, so the due date moves by exactly the seven days the cycle
      // is longer.
      expect(
        dueDateFrom(DueDateInput.lastPeriod, DateTime(2026, 1, 1),
            cycleLength: 35),
        DateTime(2026, 10, 15),
      );
      expect(
        dueDateFrom(DueDateInput.lastPeriod, DateTime(2026, 1, 1),
            cycleLength: 21),
        DateTime(2026, 10, 1),
      );
    });

    test('a leap year does not lose a day', () {
      // 29 February 2028 plus 280 days crosses the leap day itself.
      expect(
        dueDateFrom(DueDateInput.lastPeriod, DateTime(2028, 2, 29)),
        DateTime(2028, 12, 5),
      );
    });
  });

  group('the due date from conception', () {
    test('is 266 days, the same 40 weeks counted from the other end', () {
      expect(
        dueDateFrom(DueDateInput.conception, DateTime(2026, 1, 1)),
        DateTime(2026, 9, 24),
      );
    });

    test('holds in a leap year too', () {
      expect(
        dueDateFrom(DueDateInput.conception, DateTime(2028, 2, 29)),
        DateTime(2028, 11, 21),
      );
    });
  });

  test('a due date she was already given is kept, time of day and all', () {
    expect(
      dueDateFrom(DueDateInput.knownDueDate, DateTime(2026, 10, 8, 13, 45)),
      DateTime(2026, 10, 8),
    );
  });

  group('where she is today', () {
    final due = DateTime(2026, 10, 8);

    test('the due date itself is 40 weeks and 0 days', () {
      final today = gestationAt(dueDate: due, now: due);
      expect(today.weeks, 40);
      expect(today.days, 0);
      expect(today.daysLeft, 0);
      expect(today.overdue, isFalse);
      expect(today.trimester, CalTrimester.third);
    });

    test('the day before is 39 weeks and 6 days', () {
      final today = gestationAt(
        dueDate: due,
        now: due.subtract(const Duration(days: 1)),
      );
      expect(today.weeks, 39);
      expect(today.days, 6);
      expect(today.daysLeft, 1);
    });

    test('one day past the date is 40 weeks and 1 day, and says it is past', () {
      final today = gestationAt(
        dueDate: due,
        now: due.add(const Duration(days: 1)),
      );
      expect(today.weeks, 40);
      expect(today.days, 1);
      expect(today.daysLeft, -1);
      expect(today.overdue, isTrue);
    });

    test('a date in the first trimester reads week and day, not a fraction', () {
      // 1 January plus 59 days is 1 March: eight weeks and three days.
      final today = gestationAt(dueDate: due, now: DateTime(2026, 3, 1));
      expect(today.weeks, 8);
      expect(today.days, 3);
      expect(today.daysSoFar, 59);
      expect(today.trimester, CalTrimester.first);
    });

    test('a date before the last period is week 0 with nothing negative', () {
      final today = gestationAt(dueDate: due, now: DateTime(2025, 12, 20));
      expect(today.weeks, 0);
      expect(today.days, 0);
      expect(today.daysSoFar, lessThan(0));
      expect(today.started, isFalse);
    });
  });

  group('the trimester edges', () {
    final due = DateTime(2026, 10, 8);
    DateTime onDay(int daysSoFar) =>
        due.subtract(Duration(days: 280 - daysSoFar));

    test('12 weeks 6 days is the first trimester and 13 weeks is the second',
        () {
      expect(gestationAt(dueDate: due, now: onDay(90)).trimester,
          CalTrimester.first,
          reason: '12 weeks and 6 days is still the first trimester');
      expect(gestationAt(dueDate: due, now: onDay(91)).trimester,
          CalTrimester.second,
          reason: '13 weeks and 0 days starts the second');
    });

    test('27 weeks 6 days is the second trimester and 28 weeks is the third',
        () {
      expect(gestationAt(dueDate: due, now: onDay(195)).trimester,
          CalTrimester.second);
      expect(gestationAt(dueDate: due, now: onDay(196)).trimester,
          CalTrimester.third);
    });
  });
}
