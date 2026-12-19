import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/signature/gestation.dart';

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

  test('the plan week is held between 4 and 40', () {
    expect(planWeekFor(0), 4);
    expect(planWeekFor(4), 4);
    expect(planWeekFor(28), 28);
    expect(planWeekFor(41), 40);
  });

  test('the time of day does not shift the week', () {
    final evening = DateTime(2026, 12, 19, 23, 30);
    final due = DateTime(2026, 12, 19, 0, 1).add(const Duration(days: 140));
    expect(weeksPregnant(dueDate: due, now: evening),
        weeksPregnant(dueDate: due, now: now));
  });
}
