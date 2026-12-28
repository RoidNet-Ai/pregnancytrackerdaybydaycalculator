// The size line is the one thing the app that came before this one showed every
// week, and it is the promise its listing still makes. It is also the easiest
// thing in the app to turn into a false claim: a card that prints "an avocado"
// as if it measured the baby is stating something no growth chart states.
//
// So the rule is pinned here rather than left to whoever writes the next week:
// every pregnancy week carries an illustration in both languages, no recovery
// week carries one, and the screens that print it have a sentence in both
// languages saying it is an illustration and not a measurement.
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/l10n/strings.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/signature/gestation.dart';
import 'package:pregnancytrackerdaybydaycalculator/spec.dart';

void main() {
  test('every week from 4 has a size, and no recovery week invents one', () {
    var pregnancyWeeks = 0;
    for (final week in spec.weeks) {
      if (week.phase == WeekPhase.pregnancy) {
        pregnancyWeeks++;
        // Weeks 1 to 3 are the dating weeks: the period, the days before
        // ovulation, fertilisation. There is no baby to compare to a fruit yet,
        // so a size on those weeks would be the one false claim in the plan.
        if (week.weekNumber < 4) {
          expect(week.sizeEn.trim(), isEmpty,
              reason: 'week ${week.weekNumber} claims a size before there is a baby');
          expect(week.sizeAr.trim(), isEmpty,
              reason: 'week ${week.weekNumber} claims a size before there is a baby');
        } else {
          expect(week.sizeEn.trim(), isNotEmpty,
              reason: 'week ${week.weekNumber} has no English size');
          expect(week.sizeAr.trim(), isNotEmpty,
              reason: 'week ${week.weekNumber} has no Arabic size');
          expect(RegExp(r'[\u0600-\u06FF]').hasMatch(week.sizeAr), isTrue,
              reason: 'week ${week.weekNumber} Arabic size is not Arabic');
        }
      } else {
        expect(week.sizeEn.trim(), isEmpty,
            reason: 'recovery week ${week.weekNumber} carries a size');
        expect(week.sizeAr.trim(), isEmpty,
            reason: 'recovery week ${week.weekNumber} carries a size');
      }
    }
    // The plan's pregnancy half is 42 weeks, every one of them: a count that
    // falls over means a week was lost rather than that this test is out of date.
    expect(pregnancyWeeks, 42);
  });

  test('the size is called an illustration in both languages', () {
    final row = appStrings['size_illustration'];
    expect(row, isNotNull, reason: 'the size note is missing');
    expect(row!['en']!.toLowerCase(), contains('not a measurement'));
    expect(row['ar']!, contains('ليست قياساً'));
  });

  test('a last period gives the same due date the app already counts with', () {
    final lastPeriod = DateTime(2026, 3, 1);
    final due = dueDateFromLastPeriod(lastPeriod);
    expect(due.difference(lastPeriod).inDays, pregnancyDays);
    // The two ways in agree: week 0 on the day of the period, week 40 on the
    // due date, and 280 days between them - the rule weeksPregnant already
    // applies to a due date someone typed in.
    expect(weeksPregnant(dueDate: due, now: lastPeriod), 0);
    expect(weeksPregnant(dueDate: due, now: due), 40);
    expect(daysToDue(dueDate: due, now: lastPeriod), pregnancyDays);
  });
}
