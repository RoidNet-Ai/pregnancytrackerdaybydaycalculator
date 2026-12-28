// One value, converted back and forth. The app counts every week number from
// the first day of the last period, so a person who knows her conception date
// or her transfer date has that converted once, here, rather than a second
// count living on another screen. If these round trips break, every week number
// in the app moves.
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/features/signature/gestation.dart';

void main() {
  test('a conception date converts back to the same last period', () {
    final lastPeriod = DateTime(2026, 1, 1);
    final conception = lastPeriod.add(const Duration(days: 14));
    expect(lastPeriodFromConception(conception), lastPeriod);
  });

  test('a day-5 transfer converts back to the same last period', () {
    final lastPeriod = DateTime(2026, 3, 10);
    final transfer = lastPeriod.add(const Duration(days: 19));
    expect(lastPeriodFromTransfer(transfer, embryoDay: 5), lastPeriod);
  });

  test('a day-3 transfer converts back to the same last period', () {
    final lastPeriod = DateTime(2026, 3, 10);
    final transfer = lastPeriod.add(const Duration(days: 17));
    expect(lastPeriodFromTransfer(transfer, embryoDay: 3), lastPeriod);
  });

  test('a known pair agrees with the due date it came from', () {
    // 1 January plus 280 days is 8 October; conception is fourteen days later
    // than the period, and both routes must land on the same due date.
    final lastPeriod = DateTime(2026, 1, 1);
    final fromPeriod = dueDateFromLastPeriod(lastPeriod);
    final fromConception = dueDateFromConception(DateTime(2026, 1, 15));
    expect(fromConception, fromPeriod);
    expect(fromPeriod, DateTime(2026, 10, 8));
  });

  test('a transfer date other than day 3 or 5 is refused', () {
    expect(() => lastPeriodFromTransfer(DateTime(2026, 3, 1), embryoDay: 4),
        throwsArgumentError);
  });

  test('the stored due date gives back the last period it was counted from', () {
    final lastPeriod = DateTime(2026, 1, 1);
    expect(lastPeriodFromDue(dueDateFromLastPeriod(lastPeriod)), lastPeriod);
  });
}
