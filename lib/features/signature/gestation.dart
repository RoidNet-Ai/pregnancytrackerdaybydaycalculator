/// Where the person is in the pregnancy, from the due date they entered.
///
/// One function, one rule, so the number on the home screen, the number in the
/// week list and the number in the report cannot disagree. Pregnancy is counted
/// from the first day of the last period, and the due date is that day plus 280
/// days, which is 40 weeks - the convention the NHS uses.
library;

import '../../spec.dart';

/// The two dates the plan runs on. They are named here rather than written out
/// in each screen: the home card and the week list have to read the same keys,
/// or one of them shows the pregnancy phase to a woman who has given birth.
const String kDueDateKey = 'due_date';
const String kBirthDateKey = 'birth_date';

/// Days from the first day of the last period to the due date.
const int pregnancyDays = 280;

/// Whole weeks pregnant on [now], for a person whose due date is [dueDate].
///
/// 0 means the first week has not finished. The result is not clamped: the
/// caller decides how to show a person who is past 40 weeks, because "41 weeks"
/// and "9 days overdue" are different sentences.
int weeksPregnant({required DateTime dueDate, required DateTime now}) {
  final today = DateTime(now.year, now.month, now.day);
  final due = DateTime(dueDate.year, dueDate.month, dueDate.day);
  final daysLeft = due.difference(today).inDays;
  final daysSinceStart = pregnancyDays - daysLeft;
  if (daysSinceStart < 0) return 0;
  return daysSinceStart ~/ 7;
}

/// Days from conception to the due date: the same 40 weeks counted from the
/// other end, which is the 280 days less the two weeks before ovulation.
const int conceptionDays = 266;

DateTime _dayOnly(DateTime value) =>
    DateTime(value.year, value.month, value.day);

/// The due date that follows from the first day of the last period.
///
/// The rule the app already counts with, read the other way round: the due date
/// is [pregnancyDays] after that day. A person who knows the date of her last
/// period has a due date already, and asking her for one she was never given is
/// where an app loses her at the first screen.
///
/// [cycleLength] is her own cycle, because 280 days assumes ovulation on day 14
/// of a 28-day cycle. A 35-day cycle ovulates about a week later, so the due
/// date moves a week later with it. Someone who does not know her cycle leaves
/// it at 28 and gets exactly the answer she would have got without the question.
DateTime dueDateFromLastPeriod(DateTime lastPeriod, {int cycleLength = 28}) {
  final shift = cycleLength.clamp(20, 45) - 28;
  return _dayOnly(lastPeriod).add(Duration(days: pregnancyDays + shift));
}

/// The due date from the day of conception: [conceptionDays], counted from the
/// other end of the same 40 weeks.
DateTime dueDateFromConception(DateTime conception) =>
    _dayOnly(conception).add(const Duration(days: conceptionDays));

/// The due date from an IVF transfer on [embryoDay], which is day 3 or day 5.
///
/// The embryo is already that many days old when it is transferred, so those
/// days come off the 266: a day-5 transfer is 261 days to the due date and a
/// day-3 transfer is 263. A person who knows her transfer day should not have
/// to work backwards to a period date she was never counting.
DateTime dueDateFromTransfer(DateTime transfer, {required int embryoDay}) {
  if (embryoDay != 3 && embryoDay != 5) {
    throw ArgumentError.value(embryoDay, 'embryoDay', 'is 3 or 5');
  }
  return _dayOnly(transfer).add(Duration(days: conceptionDays - embryoDay));
}

/// The first day of the last period, from the due date the app stores.
///
/// The app keeps the due date and nothing else, but the hero and the entry flow
/// both need to say what the week is counted from, and that is this date. It
/// lives here beside the other conversions so the 280 is written once: a second
/// copy at a call site is a week number that drifts.
DateTime lastPeriodFromDue(DateTime dueDate) =>
    _dayOnly(dueDate).subtract(const Duration(days: pregnancyDays));

/// The first day of the last period, for a person who knows her conception date
/// instead. The app counts from one value and only one, so every alternative
/// entry converts here rather than keeping a second date of its own: 280 days
/// back from the due date, 266 forward from conception, and the difference is
/// the fortnight the count starts before conception.
DateTime lastPeriodFromConception(DateTime conception) =>
    _dayOnly(conception)
        .subtract(const Duration(days: pregnancyDays - conceptionDays));

/// The same, for an IVF transfer on [embryoDay]. The embryo was already that
/// many days old when it was transferred, so those days come off as well: a
/// day-5 transfer means the count starts nineteen days before it.
DateTime lastPeriodFromTransfer(DateTime transfer, {required int embryoDay}) {
  if (embryoDay != 3 && embryoDay != 5) {
    throw ArgumentError.value(embryoDay, 'embryoDay', 'is 3 or 5');
  }
  return _dayOnly(transfer).subtract(
      Duration(days: pregnancyDays - conceptionDays + embryoDay));
}

/// Days until the due date; negative once it has passed.
int daysToDue({required DateTime dueDate, required DateTime now}) {
  final today = DateTime(now.year, now.month, now.day);
  final due = DateTime(dueDate.year, dueDate.month, dueDate.day);
  return due.difference(today).inDays;
}

/// The week of the plan to show.
///
/// The plan now carries every week from 1 to 42, so the only clamping left is
/// at the ends: a date that puts someone before the first week shows week 1,
/// and past the last one shows week 42 rather than a week the plan does not
/// have. Weeks 1 to 3 are the dating weeks - the period, the days before
/// ovulation, and fertilisation - and they are in the plan because a person who
/// has just missed a period is looking for exactly that explanation.
int planWeekFor(int weeks) {
  if (weeks < 1) return 1;
  if (weeks > 42) return 42;
  return weeks;
}

/// Days since the birth; negative while the birth date is still ahead.
int daysSinceBirth({required DateTime birthDate, required DateTime now}) {
  final today = DateTime(now.year, now.month, now.day);
  final birth = DateTime(birthDate.year, birthDate.month, birthDate.day);
  return today.difference(birth).inDays;
}

/// The recovery week for a person [days] days after the birth.
///
/// 0 means the birth date is still ahead. Past twelve weeks it stays at 12:
/// the programme has finished, and the app says so rather than inventing a
/// thirteenth week. One rule, so the home card, the week list and the report
/// cannot disagree about which week she is in.
int recoveryWeekFor(int days) {
  if (days < 0) return 0;
  return (days ~/ 7 + 1).clamp(1, 12);
}

/// The index in [weeks] of the pregnancy week to show for gestational [week].
///
/// The plan carries a week every two weeks (4, 6, 8 and so on), so week 21 has
/// no entry of its own. It shows the last entry at or below it, week 20, which
/// is the content that still applies. Falling back to the first entry, as the
/// old lookup did when no title matched, showed a woman at week 21 the
/// first-missed-period card.
int pregnancyIndexFor(List<Week> weeks, int week) {
  var best = -1;
  for (var i = 0; i < weeks.length; i++) {
    final w = weeks[i];
    if (w.phase == WeekPhase.pregnancy && w.weekNumber <= week) best = i;
  }
  if (best >= 0) return best;
  for (var i = 0; i < weeks.length; i++) {
    if (weeks[i].phase == WeekPhase.pregnancy) return i;
  }
  return 0;
}

/// The index in [weeks] of recovery week [week], or -1 when the plan has none.
int recoveryIndexFor(List<Week> weeks, int week) {
  for (var i = 0; i < weeks.length; i++) {
    final w = weeks[i];
    if (w.phase == WeekPhase.afterBirth && w.weekNumber == week) return i;
  }
  return -1;
}
