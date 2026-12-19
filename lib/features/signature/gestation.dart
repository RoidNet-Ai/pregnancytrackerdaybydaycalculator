/// Where the person is in the pregnancy, from the due date they entered.
///
/// One function, one rule, so the number on the home screen, the number in the
/// week list and the number in the report cannot disagree. Pregnancy is counted
/// from the first day of the last period, and the due date is that day plus 280
/// days, which is 40 weeks - the convention the NHS uses.
library;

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

/// Days until the due date; negative once it has passed.
int daysToDue({required DateTime dueDate, required DateTime now}) {
  final today = DateTime(now.year, now.month, now.day);
  final due = DateTime(dueDate.year, dueDate.month, dueDate.day);
  return due.difference(today).inDays;
}

/// The week of the plan to show: the pregnancy weeks run 4 to 40, so anything
/// before week 4 shows week 4 and anything after week 40 shows week 40.
int planWeekFor(int weeks) {
  if (weeks < 4) return 4;
  if (weeks > 40) return 40;
  return weeks;
}
