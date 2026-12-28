import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/signature/gestation.dart';
import 'package:pregnancytrackerdaybydaycalculator/spec.dart';

void main() {
  final now = DateTime(2026, 12, 19);

  test('a due date 280 days away is the start', () {
    expect(weeksPregnant(dueDate: now.add(const Duration(days: 280)), now: now), 0);
    expect(daysToDue(dueDate: now.add(const Duration(days: 280)), now: now), 280);
  });

  test('half way is twenty weeks', () {
    expect(weeksPregnant(dueDate: now.add(const Duration(days: 140)), now: now), 20);
  });

  test('the due date itself is forty weeks', () {
    expect(weeksPregnant(dueDate: now, now: now), 40);
    expect(daysToDue(dueDate: now, now: now), 0);
  });

  test('a passed due date goes past forty and says how far', () {
    final late = now.subtract(const Duration(days: 9));
    expect(weeksPregnant(dueDate: late, now: now), 41);
    expect(daysToDue(dueDate: late, now: now), -9);
  });

  test('a due date in the far future does not go negative', () {
    expect(weeksPregnant(dueDate: now.add(const Duration(days: 400)), now: now), 0);
  });

  // The plan carries every week from 1 to 42, so the clamp is at the two ends
  // and nowhere else. It used to hold the week between 4 and 40 because the
  // plan had no entry below 4: weeks 1 to 3 were the dating weeks and the app
  // opened on week 4. They are in the plan now, so a person in her first week
  // is shown the first week rather than a card about a missed period she has
  // not had.
  test('the plan week is held between 1 and 42, and only at the ends', () {
    expect(planWeekFor(0), 1);
    expect(planWeekFor(1), 1);
    expect(planWeekFor(4), 4);
    expect(planWeekFor(28), 28);
    expect(planWeekFor(41), 41);
    expect(planWeekFor(42), 42);
    expect(planWeekFor(43), 42);
    expect(planWeekFor(60), 42);
  });

  test('the time of day does not shift the week', () {
    final evening = DateTime(2026, 12, 19, 23, 30);
    final due = DateTime(2026, 12, 19, 0, 1).add(const Duration(days: 140));
    expect(weeksPregnant(dueDate: due, now: evening),
        weeksPregnant(dueDate: due, now: now));
  });

  test('the recovery weeks are counted from the birth date', () {
    final birth = DateTime(2026, 12, 1);
    expect(daysSinceBirth(birthDate: birth, now: birth), 0);
    expect(daysSinceBirth(birthDate: birth, now: DateTime(2026, 12, 15)), 14);
    expect(daysSinceBirth(birthDate: DateTime(2026, 12, 20), now: birth), -19);
  });

  test('recovery week one starts on the day of the birth and stops at twelve', () {
    expect(recoveryWeekFor(-1), 0);
    expect(recoveryWeekFor(0), 1);
    expect(recoveryWeekFor(6), 1);
    expect(recoveryWeekFor(7), 2);
    expect(recoveryWeekFor(83), 12);
    expect(recoveryWeekFor(84), 12);
    expect(recoveryWeekFor(400), 12);
  });

  test('the pregnancy week shown is the week itself', () {
    // The plan carries every week from 1 to 42 now, so the lookup lands on the
    // week it was asked for. It is still "the last entry at or below the week"
    // rather than an exact match, and that is deliberate: it is the rule that
    // keeps a missing week showing the content that still applies instead of
    // the first card in the list.
    //
    // This is not a style preference. The lookup used to match a title prefix
    // and, when nothing matched, return the first entry: a woman at week 21 was
    // shown "Week 4: the first missed period", and nothing on the screen said
    // the lookup had missed. If a future simplification replaces this with a
    // fallback, that is the bug it reintroduces.
    expect(spec.weeks[pregnancyIndexFor(spec.weeks, 1)].weekNumber, 1);
    expect(spec.weeks[pregnancyIndexFor(spec.weeks, 2)].weekNumber, 2);
    expect(spec.weeks[pregnancyIndexFor(spec.weeks, 4)].weekNumber, 4);
    expect(spec.weeks[pregnancyIndexFor(spec.weeks, 5)].weekNumber, 5);
    expect(spec.weeks[pregnancyIndexFor(spec.weeks, 21)].weekNumber, 21);
    expect(spec.weeks[pregnancyIndexFor(spec.weeks, 40)].weekNumber, 40);
    expect(spec.weeks[pregnancyIndexFor(spec.weeks, 42)].weekNumber, 42);
    // Past the last pregnancy week there is nothing later to show, so it stays
    // on 42 rather than running into the recovery half.
    expect(spec.weeks[pregnancyIndexFor(spec.weeks, 44)].weekNumber, 42);
    expect(spec.weeks[pregnancyIndexFor(spec.weeks, 44)].phase, WeekPhase.pregnancy);
  });

  test('a recovery week resolves to a week after the birth, and week 13 does not', () {
    final i = recoveryIndexFor(spec.weeks, 2);
    expect(i, isNonNegative);
    expect(spec.weeks[i].phase, WeekPhase.afterBirth);
    expect(spec.weeks[i].weekNumber, 2);
    expect(recoveryIndexFor(spec.weeks, 13), -1);
  });

  test('the plan carries both halves, the pregnancy weeks and twelve after', () {
    // Forty-two pregnancy weeks: the plan runs from the first day of the last
    // period to the due date and past it, so no week in between is a gap.
    expect(spec.weeks.where((w) => w.phase == WeekPhase.pregnancy).length, 42);
    expect(spec.weeks.where((w) => w.phase == WeekPhase.afterBirth).length, 12);
    // The recovery weeks are numbered 1 to 12 again, so a number alone never
    // says which half a week is in. Every lookup below the data filters on
    // phase for that reason.
    expect(spec.weeks.where((w) => w.phase == WeekPhase.afterBirth).map((w) => w.weekNumber),
        List<int>.generate(12, (i) => i + 1));
  });
}
