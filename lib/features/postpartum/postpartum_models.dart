/// What a postpartum card is: one idea, one source, and the day that source
/// was read.
///
/// The pregnancy weeks already work this way, and the reason is the same here.
/// A mother reading at three in the morning needs to know whether what she is
/// feeling is ordinary, and the app is only worth trusting if every sentence it
/// says that about can name where the sentence came from.
library;

import '../../spec.dart';
import 'postpartum_sources.dart';

/// How fast something needs attention. Three words, and each one has a colour
/// and a place on the page: a card that cannot say which of the three it is has
/// no business being on the danger page.
enum PpUrgency { soon, today, now }

/// Anything in this track that makes a claim about a body.
///
/// The test suite walks every list of these and fails on one without a source,
/// so the rule is enforced rather than remembered.
abstract class PpSourced {
  Source get source;
  String get checkedEn;
  String get checkedAr;
  String checked(String lang) => lang == 'ar' ? checkedAr : checkedEn;
}

/// Which birth a recovery card is about.
///
/// A card that holds for every birth is [any]; the two that do not say so, and
/// the recovery page filters on the birth she had rather than showing her a
/// caesarean card she has no use for.
enum PpBirthKind { any, vaginal, caesarean }

class PpCard implements PpSourced {
  const PpCard({
    required this.titleEn,
    required this.titleAr,
    required this.bodyEn,
    required this.bodyAr,
    required this.source,
    this.kind = PpBirthKind.any,
    this.urgency = PpUrgency.soon,
    this.checkedEn = ppCheckedEn,
    this.checkedAr = ppCheckedAr,
  });

  final String titleEn;
  final String titleAr;
  final String bodyEn;
  final String bodyAr;

  @override
  final Source source;
  final PpBirthKind kind;
  final PpUrgency urgency;

  @override
  final String checkedEn;
  @override
  final String checkedAr;

  @override
  String checked(String lang) => lang == 'ar' ? checkedAr : checkedEn;

  String title(String lang) => lang == 'ar' ? titleAr : titleEn;
  String body(String lang) => lang == 'ar' ? bodyAr : bodyEn;
}

/// One of the first forty days.
///
/// Four fields, because those are the four questions a woman has in the first
/// weeks: what is my body doing, is this normal, what would not be normal, and
/// what is the one thing to do today. The last one is singular on purpose. A
/// list of seven things on day three is a list she will not do.
class PpDay implements PpSourced {
  const PpDay({
    required this.day,
    required this.bodyEn,
    required this.bodyAr,
    required this.normalEn,
    required this.normalAr,
    required this.watchEn,
    required this.watchAr,
    required this.todoEn,
    required this.todoAr,
    required this.source,
    this.checkedEn = ppCheckedEn,
    this.checkedAr = ppCheckedAr,
  });

  /// 1 to 40. Day 1 is the day of the birth.
  final int day;
  final String bodyEn;
  final String bodyAr;
  final String normalEn;
  final String normalAr;
  final String watchEn;
  final String watchAr;
  final String todoEn;
  final String todoAr;

  @override
  final Source source;
  @override
  final String checkedEn;
  @override
  final String checkedAr;

  @override
  String checked(String lang) => lang == 'ar' ? checkedAr : checkedEn;

  String body(String lang) => lang == 'ar' ? bodyAr : bodyEn;
  String normal(String lang) => lang == 'ar' ? normalAr : normalEn;
  String watch(String lang) => lang == 'ar' ? watchAr : watchEn;
  String todo(String lang) => lang == 'ar' ? todoAr : todoEn;
}

/// An appointment that follows from the birth date.
///
/// Held as a window in days rather than a date, because that is how the
/// guidance is written ("within 72 hours", "5 to 8 days", "6 to 8 weeks"), and
/// a single invented day would be the app guessing at a schedule it was given
/// as a range.
class PpAppointment implements PpSourced {
  const PpAppointment({
    required this.id,
    required this.labelEn,
    required this.labelAr,
    required this.fromDay,
    required this.toDay,
    required this.noteEn,
    required this.noteAr,
    required this.source,
    this.checkedEn = ppCheckedEn,
    this.checkedAr = ppCheckedAr,
  });

  final String id;
  final String labelEn;
  final String labelAr;

  /// Days after the birth, inclusive. A single-day event has fromDay == toDay.
  final int fromDay;
  final int toDay;
  final String noteEn;
  final String noteAr;

  @override
  final Source source;
  @override
  final String checkedEn;
  @override
  final String checkedAr;

  @override
  String checked(String lang) => lang == 'ar' ? checkedAr : checkedEn;

  String label(String lang) => lang == 'ar' ? labelAr : labelEn;
  String note(String lang) => lang == 'ar' ? noteAr : noteEn;

  /// The date the window opens, for a baby born on [birthDate].
  DateTime opensOn(DateTime birthDate) => ppAddDays(birthDate, fromDay);
  DateTime closesOn(DateTime birthDate) => ppAddDays(birthDate, toDay);
}

/// A vaccination, at a fixed age in days.
class PpVaccine implements PpSourced {
  const PpVaccine({
    required this.id,
    required this.atDay,
    required this.labelEn,
    required this.labelAr,
    required this.source,
    this.checkedEn = ppCheckedEn,
    this.checkedAr = ppCheckedAr,
  });

  final String id;
  final int atDay;
  final String labelEn;
  final String labelAr;

  @override
  final Source source;
  @override
  final String checkedEn;
  @override
  final String checkedAr;

  @override
  String checked(String lang) => lang == 'ar' ? checkedAr : checkedEn;

  String label(String lang) => lang == 'ar' ? labelAr : labelEn;

  DateTime dueOn(DateTime birthDate) => ppAddDays(birthDate, atDay);
}

/// What to expect of sleep and feeding in one week after the birth.
class PpWeekExpectation implements PpSourced {
  const PpWeekExpectation({
    required this.week,
    required this.sleepEn,
    required this.sleepAr,
    required this.feedEn,
    required this.feedAr,
    required this.source,
    this.checkedEn = ppCheckedEn,
    this.checkedAr = ppCheckedAr,
  });

  /// 1 to 12: the same twelve weeks the plan's recovery half runs on.
  final int week;
  final String sleepEn;
  final String sleepAr;
  final String feedEn;
  final String feedAr;

  @override
  final Source source;
  @override
  final String checkedEn;
  @override
  final String checkedAr;

  @override
  String checked(String lang) => lang == 'ar' ? checkedAr : checkedEn;

  String sleep(String lang) => lang == 'ar' ? sleepAr : sleepEn;
  String feed(String lang) => lang == 'ar' ? feedAr : feedEn;
}

/// A date-only day [days] after [date].
///
/// Built from the calendar fields rather than by adding a duration to a local
/// DateTime: on the day a clock goes forward, adding 24 hours lands at 23:00 on
/// the same day, and an appointment that says "8 weeks" would drift by a day
/// twice a year. The constructor normalises the overflow, which is the whole
/// arithmetic this needs.
DateTime ppAddDays(DateTime date, int days) =>
    DateTime(date.year, date.month, date.day + days);

/// The day of the first forty that [now] is, for a baby born on [birthDate].
///
/// 1 is the day of the birth. A negative number means the birth date is still
/// ahead, and the caller says so rather than showing day one to a woman who has
/// not given birth.
int ppDayNumber({required DateTime birthDate, required DateTime now}) {
  final birth = DateTime(birthDate.year, birthDate.month, birthDate.day);
  final today = DateTime(now.year, now.month, now.day);
  return today.difference(birth).inDays + 1;
}

/// The week after the birth, 1 to 12, for [days] days since the birth.
///
/// The same rule the plan's recovery weeks use, so the day page and the sleep
/// page cannot disagree about which week she is in.
int ppWeekNumber(int days) {
  if (days < 0) return 0;
  return (days ~/ 7 + 1).clamp(1, 12);
}
