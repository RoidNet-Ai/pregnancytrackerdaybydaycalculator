// The fifth field is the one no competitor writes in Arabic: what her own body
// is doing this week, as opposed to what the baby is doing. It is descriptive,
// so it carries no citation, and it carries no number that came from anywhere
// but a named table. Both of those are easy to break by accident later, so they
// are pinned here.
//
// The failure this test exists for is not a typo. The recovery weeks reuse the
// numbers 1 to 12 after week 42, so anything that classifies a week by its
// number instead of its phase will read a recovery week as a pregnancy week and
// hand a woman three days after a birth the body text of her first trimester.
// That is why every assertion below filters on phase and never on weekNumber.
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/spec.dart';

void main() {
  test('the plan is 42 pregnancy weeks and 12 recovery weeks, in that order', () {
    final pregnancy = spec.weeks.where((w) => w.phase == WeekPhase.pregnancy).toList();
    final recovery = spec.weeks.where((w) => w.phase == WeekPhase.afterBirth).toList();

    expect(pregnancy.length, 42, reason: 'a pregnancy week was lost or added');
    expect(recovery.length, 12, reason: 'a recovery week was lost or added');
    expect(spec.weeks.length, 54);

    // The order matters: the screen shows one list, and the recovery weeks are
    // the tail of it. A recovery week sorted before week 42 would appear in the
    // middle of the pregnancy.
    final firstRecovery = spec.weeks.indexWhere((w) => w.phase == WeekPhase.afterBirth);
    expect(firstRecovery, 42, reason: 'the recovery weeks are not the tail of the plan');
    expect(spec.weeks.skip(42).every((w) => w.phase == WeekPhase.afterBirth), isTrue);
  });

  test('no recovery week is ever read as a pregnancy week', () {
    // The numbers repeat, so a number is never the key. If this assertion ever
    // needs changing, the bug it guards against has come back.
    final pregnancyNumbers = spec.weeks
        .where((w) => w.phase == WeekPhase.pregnancy)
        .map((w) => w.weekNumber)
        .toList();
    final recoveryNumbers = spec.weeks
        .where((w) => w.phase == WeekPhase.afterBirth)
        .map((w) => w.weekNumber)
        .toList();

    expect(pregnancyNumbers, List<int>.generate(42, (i) => i + 1));
    expect(recoveryNumbers, List<int>.generate(12, (i) => i + 1),
        reason: 'the recovery weeks are numbered 1 to 12 again, by design');
    expect(recoveryNumbers.toSet().intersection(pregnancyNumbers.toSet()).isEmpty, isFalse,
        reason: 'the two halves share week numbers, which is the trap this file guards');
  });

  test('every pregnancy week says what her body is doing, in both languages', () {
    for (final week in spec.weeks.where((w) => w.phase == WeekPhase.pregnancy)) {
      expect(week.bodyEn.trim(), isNotEmpty,
          reason: 'week ${week.weekNumber} has no English body line');
      expect(week.bodyAr.trim(), isNotEmpty,
          reason: 'week ${week.weekNumber} has no Arabic body line');
      expect(RegExp(r'[\u0600-\u06FF]').hasMatch(week.bodyAr), isTrue,
          reason: 'week ${week.weekNumber} Arabic body line is not Arabic');
      // A body line is a sentence about her, not a heading.
      expect(week.bodyEn.trim().length, greaterThan(40),
          reason: 'week ${week.weekNumber} body line is a fragment');
    }
  });

  test('the body line is not the baby line and not the tip', () {
    // If a body line is copied from development or from the tip, one of the
    // three fields is doing nothing and the week reads as padded. This is the
    // check that keeps field four and field five distinct.
    for (final week in spec.weeks.where((w) => w.phase == WeekPhase.pregnancy)) {
      expect(week.bodyEn.trim(), isNot(equals(week.developmentEn.trim())),
          reason: 'week ${week.weekNumber} body line repeats the development line');
      expect(week.bodyEn.trim(), isNot(equals(week.tipEn.trim())),
          reason: 'week ${week.weekNumber} body line repeats the tip');
    }
  });

  test('no recovery week carries a body line', () {
    for (final week in spec.weeks.where((w) => w.phase == WeekPhase.afterBirth)) {
      expect(week.bodyEn.trim(), isEmpty,
          reason: 'recovery week ${week.weekNumber} carries a pregnancy body line');
      expect(week.bodyAr.trim(), isEmpty,
          reason: 'recovery week ${week.weekNumber} carries a pregnancy body line');
    }
  });

  test('the body line carries no measurement', () {
    // The length and weight table is not chosen yet, so no number with a unit
    // may appear in a field that is not sourced. Weeks and counts of things she
    // can feel are fine; centimetres and grams are not.
    final banned = RegExp(r'(\d+\s*(cm|mm|g|kg|gram|centimetre|inch))', caseSensitive: false);
    for (final week in spec.weeks.where((w) => w.phase == WeekPhase.pregnancy)) {
      expect(banned.hasMatch(week.bodyEn), isFalse,
          reason: 'week ${week.weekNumber} body line carries an unsourced measurement');
    }
  });
}
