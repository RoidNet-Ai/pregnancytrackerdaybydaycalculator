/// Where a person is in the pregnancy, in one place, for both calculators that
/// answer that question.
///
/// The due date calculator and the week-and-day screen overlap on purpose: one
/// is the way in, the other is the reference view. They must not compute the
/// week differently, so the arithmetic lives here once and both screens read
/// it. It is built on lib/features/signature/gestation.dart, the function the
/// rest of the app already counts with, so a calculator cannot disagree with
/// the home screen about which week it is.
library;

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../signature/gestation.dart';

/// Which third of the pregnancy a week falls in.
enum CalTrimester { first, second, third }

/// The last week of the first trimester, by the NHS's own division.
///
/// The NHS week-by-week guide runs the first trimester to the end of week 12,
/// the second from week 13 to week 27, and the third from week 28. Some clinics
/// start the second trimester at week 14; this app follows the NHS and says so
/// on the screen rather than picking silently.
const int firstTrimesterLastWeek = 12;

/// The last week of the second trimester.
const int secondTrimesterLastWeek = 27;

/// The trimester for a week, counted as completed weeks: 12 weeks and 6 days
/// is still the first trimester, and 13 weeks and 0 days starts the second.
CalTrimester trimesterForWeek(int completedWeeks) {
  if (completedWeeks <= firstTrimesterLastWeek) return CalTrimester.first;
  if (completedWeeks <= secondTrimesterLastWeek) return CalTrimester.second;
  return CalTrimester.third;
}

/// A point in the pregnancy: the week and the day in it, what is left, and the
/// trimester.
class GestationNow {
  const GestationNow({
    required this.weeks,
    required this.days,
    required this.daysLeft,
    required this.daysSoFar,
  });

  /// Completed weeks. 0 means the first week has not finished.
  final int weeks;

  /// The days into the current week, 0 to 6.
  final int days;

  /// Days until the due date; negative once it has passed.
  final int daysLeft;

  /// Days since the first day of the last period; negative before it.
  final int daysSoFar;

  /// True once the first day of the last period is behind us.
  bool get started => daysSoFar >= 0;

  /// True once the due date is behind us.
  bool get overdue => daysLeft < 0;

  CalTrimester get trimester => trimesterForWeek(weeks);

  /// The week as a person says it: "Week 22 day 3", with the number the app
  /// writes everywhere else.
  String label(String lang) {
    final weekWord = lang == 'ar' ? 'الأسبوع' : 'Week';
    if (days == 0) return '$weekWord ${lat(weeks)}';
    final dayWord = lang == 'ar' ? 'واليوم' : 'day';
    return '$weekWord ${lat(weeks)} $dayWord ${lat(days)}';
  }
}

/// Where [now] falls for a pregnancy due on [dueDate].
///
/// The week comes from [weeksPregnant] and the days left from [daysToDue], both
/// from the app's own gestation file: the two screens that use this cannot end
/// up a week apart from the home card.
GestationNow gestationAt({required DateTime dueDate, required DateTime now}) {
  final daysLeft = daysToDue(dueDate: dueDate, now: now);
  final daysSoFar = pregnancyDays - daysLeft;
  final weeks = weeksPregnant(dueDate: dueDate, now: now);
  final days = daysSoFar <= 0 ? 0 : daysSoFar % 7;
  return GestationNow(
    weeks: weeks,
    days: days,
    daysLeft: daysLeft,
    daysSoFar: daysSoFar,
  );
}

/// The first day of [week] of the pregnancy, counting week 1 as the week the
/// last period started.
///
/// Every date on the appointment screen is this function with a different week,
/// so the schedule and the week pages cannot be a day apart.
/// The first day of pregnancy week [week].
///
/// Week N is N completed weeks, so week 1 opens at 1+0 and week 40 opens on the
/// due date. This was seven days early: it treated week 1 as the first day of
/// the last period, which put every appointment window a week before the weeks
/// the rest of the app prints. A scan offered at "weeks 11 to 14" was dated
/// 10+0 to 13+6, which is the direction that has her turned away at the desk.
DateTime weekStartDate(DateTime dueDate, int week) {
  final due = DateTime(dueDate.year, dueDate.month, dueDate.day);
  return due.subtract(Duration(days: pregnancyDays - week * 7));
}

/// One trimester with the days it runs between.
class TrimesterSpan {
  const TrimesterSpan({required this.which, required this.start, this.end});

  final CalTrimester which;

  /// The first day of the trimester.
  final DateTime start;

  /// The last day, or null for the third trimester, which runs to the birth.
  final DateTime? end;
}

/// The three trimesters, dated from the due date.
List<TrimesterSpan> trimesterSpans(DateTime dueDate) => [
      TrimesterSpan(
        which: CalTrimester.first,
        start: weekStartDate(dueDate, 1),
        end: weekStartDate(dueDate, firstTrimesterLastWeek)
            .add(const Duration(days: 6)),
      ),
      TrimesterSpan(
        which: CalTrimester.second,
        start: weekStartDate(dueDate, firstTrimesterLastWeek + 1),
        end: weekStartDate(dueDate, secondTrimesterLastWeek)
            .add(const Duration(days: 6)),
      ),
      TrimesterSpan(
        which: CalTrimester.third,
        start: weekStartDate(dueDate, secondTrimesterLastWeek + 1),
      ),
    ];

/// The trimester's name in the app's own words, so the calculators and the
/// rest of the app call it the same thing.
String trimesterName(CalTrimester which, String lang) {
  switch (which) {
    case CalTrimester.first:
      return t('trimester_first', lang);
    case CalTrimester.second:
      return t('trimester_second', lang);
    case CalTrimester.third:
      return t('trimester_third', lang);
  }
}
