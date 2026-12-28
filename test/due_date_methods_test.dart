// Four ways in, one due date.
//
// A person can tell this app the first day of her last period, the day of
// conception, or the day of an IVF transfer on day 3 or day 5. Those are four
// different dates for the same pregnancy, and if any two of them produced a
// different week the app would disagree with itself about where she is.
//
// The arithmetic is the one the app already counts with: 40 weeks from the
// first day of the last period, which is 266 days from conception, and the
// embryo's age comes off that for a transfer.
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/features/signature/gestation.dart';

void main() {
  test('the last period gives 280 days on a 28-day cycle', () {
    final lastPeriod = DateTime(2026, 1, 1);
    final due = dueDateFromLastPeriod(lastPeriod);
    expect(due.difference(lastPeriod).inDays, pregnancyDays);
    expect(pregnancyDays, 280);
  });

  test('her own cycle moves the due date by the same number of days', () {
    final lastPeriod = DateTime(2026, 1, 1);
    // A 35-day cycle ovulates a week later than a 28-day one, so the due date
    // is a week later. A 21-day cycle is a week earlier.
    expect(dueDateFromLastPeriod(lastPeriod, cycleLength: 35)
        .difference(lastPeriod).inDays, 287);
    expect(dueDateFromLastPeriod(lastPeriod, cycleLength: 21)
        .difference(lastPeriod).inDays, 273);
    expect(dueDateFromLastPeriod(lastPeriod, cycleLength: 28)
        .difference(lastPeriod).inDays, 280);
  });

  test('a cycle outside the plausible range is pulled back into it', () {
    final lastPeriod = DateTime(2026, 1, 1);
    // 20 and 45 days are the ends of the range a person can enter; a value
    // outside it is clamped rather than believed, because a typed 300 would
    // otherwise move the due date by most of a year.
    expect(dueDateFromLastPeriod(lastPeriod, cycleLength: 10)
        .difference(lastPeriod).inDays, 272);
    expect(dueDateFromLastPeriod(lastPeriod, cycleLength: 300)
        .difference(lastPeriod).inDays, 297);
  });

  test('conception and a 28-day cycle agree to the day', () {
    final lastPeriod = DateTime(2026, 1, 1);
    final conception = lastPeriod.add(const Duration(days: 14));
    expect(dueDateFromConception(conception), dueDateFromLastPeriod(lastPeriod));
    expect(conceptionDays, 266);
  });

  test('an IVF transfer counts the embryo age off the 266', () {
    final transfer = DateTime(2026, 1, 10);
    expect(dueDateFromTransfer(transfer, embryoDay: 5)
        .difference(transfer).inDays, 261);
    expect(dueDateFromTransfer(transfer, embryoDay: 3)
        .difference(transfer).inDays, 263);
    // Anything that is not day 3 or day 5 is a mistake, not a third protocol.
    expect(() => dueDateFromTransfer(transfer, embryoDay: 4),
        throwsArgumentError);
  });

  test('four ways in, one due date and one week number', () {
    // One pregnancy, described four ways: period on 1 January, ovulation and
    // conception on 15 January, a day-5 transfer on 20 January, a day-3
    // transfer on 18 January.
    //
    // The transfer dates are AFTER fertilisation, not before it: the embryo is
    // already five days old when it is put back, so the transfer is 15 January
    // plus five. The first version of this fixture had them ten days early,
    // which made the test fail on arithmetic that was right - a fixture is a
    // claim about the world and this one was wrong about the protocol.
    final lastPeriod = DateTime(2026, 1, 1);
    final conception = DateTime(2026, 1, 15);
    final day5 = DateTime(2026, 1, 20);
    final day3 = DateTime(2026, 1, 18);

    final due = dueDateFromLastPeriod(lastPeriod);
    expect(dueDateFromConception(conception), due);
    expect(dueDateFromTransfer(day5, embryoDay: 5), due);
    expect(dueDateFromTransfer(day3, embryoDay: 3), due);

    // And the week the app shows is the same whichever way she came in.
    final today = DateTime(2026, 6, 1);
    for (final same in [
      dueDateFromLastPeriod(lastPeriod),
      dueDateFromConception(conception),
      dueDateFromTransfer(day5, embryoDay: 5),
      dueDateFromTransfer(day3, embryoDay: 3),
    ]) {
      expect(weeksPregnant(dueDate: same, now: today),
          weeksPregnant(dueDate: due, now: today));
      expect(daysToDue(dueDate: same, now: today),
          daysToDue(dueDate: due, now: today));
    }
  });
}
