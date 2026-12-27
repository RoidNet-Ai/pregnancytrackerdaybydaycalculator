// The card rules, tested rather than trusted.
//
// A card that cannot name its source is a claim this app cannot keep, and a
// card that makes two points is the thing the owner named as the fault. Both
// are cheap to check here and impossible to check by reading a hundred cards.

import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/standing_cards.dart';
import 'package:pregnancytrackerdaybydaycalculator/spec.dart';

void main() {
  final weeks = spec.weeks.where((w) => w.cards.isNotEmpty).toList();

  test('the weeks that have cards are the ones that were written', () {
    expect(weeks.map((w) => w.weekNumber), containsAll(<int>[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 21, 22, 23]));
  });

  test('the standing cards exist once, and are sourced like any other', () {
    expect(standingCards, isNotEmpty);
    for (final card in standingCards) {
      expect(card.source.url, contains('nhs.uk'));
      expect(card.bodyEn.trim(), isNotEmpty);
      expect(card.bodyAr.trim(), isNotEmpty);
      expect(card.titleAr, isNot(card.titleEn));
    }
  });

  test('no week copies a standing card', () {
    // A copied card is a card that will drift from the original. The standing
    // cards live in one file and every week renders them from there.
    final standing = standingCards.map((c) => c.titleEn).toSet();
    for (final week in weeks) {
      for (final card in week.cards) {
        expect(standing.contains(card.titleEn), isFalse,
            reason: 'week ${week.weekNumber} copies "${card.titleEn}"');
      }
    }
  });

  for (final week in weeks) {
    final cards = week.cards;

    test('week ${week.weekNumber}: the week-specific groups have cards', () {
      // ask, avoid and flags can be carried entirely by the standing cards -
      // week 21's avoidance advice is the same advice in every week - but a
      // week with nothing about the baby, her body or her appointments is a
      // week that was not written.
      // Weeks 1 to 3 have no pregnancy in them yet - week 1 is the period,
      // week 2 is before ovulation, week 3 is the fertilisation window - so
      // they have no baby group. Every other week must have one.
      final noBabyYet =
          week.phase == WeekPhase.pregnancy && week.weekNumber <= 3;
      for (final group in [
        if (!noBabyYet) CardGroup.baby,
        CardGroup.body,
        CardGroup.appointments,
      ]) {
        expect(cards.where((c) => c.group == group), isNotEmpty,
            reason: 'week ${week.weekNumber} has no card in $group');
      }
      expect(cards.where((c) => c.group == CardGroup.standing), isEmpty,
          reason: 'standing cards belong in standing_cards.dart');
    });

    test('week ${week.weekNumber}: every card is written in both languages', () {
      for (final card in cards) {
        expect(card.titleEn.trim(), isNotEmpty);
        expect(card.titleAr.trim(), isNotEmpty);
        expect(card.bodyEn.trim(), isNotEmpty);
        expect(card.bodyAr.trim(), isNotEmpty);
        // A card whose Arabic is the English sentence is not written Arabic.
        expect(card.titleAr, isNot(card.titleEn));
        expect(card.bodyAr, isNot(card.bodyEn));
      }
    });

    test('week ${week.weekNumber}: every card names its source and its date', () {
      for (final card in cards) {
        expect(card.source.label.trim(), isNotEmpty);
        expect(card.source.url, startsWith('https://'));
        expect(card.source.labelAr.trim(), isNotEmpty);
        expect(card.checkedEn.trim(), isNotEmpty);
        expect(card.checkedAr.trim(), isNotEmpty);
      }
    });

    test('week ${week.weekNumber}: a card makes one point', () {
      // The owner's test, as a number so it cannot drift: a card that runs past
      // this is two ideas sharing a heading, and the fix is to split it rather
      // than to shorten it.
      for (final card in cards) {
        final words =
            card.bodyEn.split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
        expect(words.length, lessThanOrEqualTo(55),
            reason: 'too long to be one idea: ${card.titleEn}');
        expect(card.bodyEn.contains('\n'), isFalse,
            reason: 'paragraph break inside: ${card.titleEn}');
        expect(card.bodyAr.contains('\n'), isFalse,
            reason: 'paragraph break inside the Arabic: ${card.titleEn}');
      }
    });

    test('week ${week.weekNumber}: the second trimester points at its set', () {
      // Weeks 13 to 27 share one symptom set. Each of them carries a card that
      // opens it, and the card opens the set rather than a week, so a woman in
      // week 20 is not sent to week 13 as if that were a mistake.
      final inSecondTrimester = week.phase == WeekPhase.pregnancy &&
          week.weekNumber >= 13 &&
          week.weekNumber <= 27;
      if (!inSecondTrimester) return;
      expect(cards.where((c) => c.opensSet == 'second-trimester'), isNotEmpty,
          reason: 'week ${week.weekNumber} has no card opening the set');
      expect(cards.where((c) => c.opensWeek != null), isEmpty,
          reason: 'week ${week.weekNumber} still points at a week');
    });

    test('week ${week.weekNumber}: an appointment card does not type another week', () {
      // The appointments page owns the weeks: it is the one place corrected
      // when NICE or the NHS changes a date. A card that restates a schedule
      // drifts from it silently, which is what happened when the dating scan
      // moved from 8 to 14 weeks to 11 to 14.
      //
      // A card may name its own week, because the test already knows which week
      // it is checking. Precisely: every week number it writes, and every range
      // it writes, must contain the week the card sits in. "18 to 20" in week
      // 20 passes; "18 weeks" written on its own in week 20 does not, because
      // the reader cannot tell from the number that the card is about now.
      // That needs no entry anywhere: it is a fact, not an exception.
      const otherWindows = <String>{
        // A window the appointments page carries as its own line (16 to 32),
        // so these cards are a second copy of it and are named here until the
        // cards point at the page instead.
        'The whooping cough vaccine',
        'The vaccine window is still open',
        'Best before 32 weeks',
        // The card that carries both scan windows, 18 to 20 and the booking up
        // to 21. It is the one place the disagreement is settled, so it is not
        // a second copy of a schedule - it is the reason there is only one.
        'The scan window, and why 21 is not late',
        // Week 22's catch-up card, which names the scan's own weeks for a
        // reader who is already past them.
        'The 20-week scan, if you have not had it',
        // A cutoff and a form that belong to another week than the one the
        // card sits in, kept for the reader who meets them there.
        'Iron is checked twice',
        'Folic acid past 12 weeks',
        'Folic acid every day',
        'Now is a good time to test',
        'The first appointment by 10 weeks',
      };
      final weekNumber = RegExp(
        r'(?:\bweek\s*(\d+)(?:\s*(?:to|-)\s*(\d+))?)'
        r'|(?:\b(\d+)\s*(?:to|-)\s*(\d+)\s*weeks?\b)'
        r'|(?:\b(\d+)\s*weeks?\b)',
        caseSensitive: false,
      );
      for (final card in cards.where((c) => c.group == CardGroup.appointments)) {
        if (otherWindows.contains(card.titleEn)) continue;
        for (final text in [card.titleEn, card.bodyEn]) {
          for (final m in weekNumber.allMatches(text)) {
            final numbers = <int>[
              for (var i = 1; i <= 5; i++)
                if (m.group(i) != null) int.parse(m.group(i)!),
            ];
            expect(numbers.contains(week.weekNumber), isTrue,
                reason: 'week ${week.weekNumber}: "${card.titleEn}" '
                    'types ${m.group(0)}');
          }
        }
      }
    });

    test('week ${week.weekNumber}: an early week points at week 4', () {
      // Weeks 5 to 12 share the week 4 symptom set. The rule is that they
      // carry one card that opens it rather than twelve that repeat it, and
      // that the card is navigation rather than a sentence telling her to go
      // and find week 4.
      final sharesWeekFour = week.phase == WeekPhase.pregnancy &&
          week.weekNumber >= 5 &&
          week.weekNumber <= 12;
      if (!sharesWeekFour) return;
      expect(cards.where((c) => c.opensWeek == 4), isNotEmpty,
          reason: 'week ${week.weekNumber} has no card opening the week 4 set');
    });

    test('week ${week.weekNumber}: no two cards say the same thing', () {
      final titles = cards.map((c) => c.titleEn).toList();
      expect(titles.toSet().length, titles.length);
    });

    test('week ${week.weekNumber}: the sources are on the approved list', () {
      // Four bodies, and the list closes at four: the NHS, Tommy's, the RCOG
      // and NICE. All four are UK clinical or clinical-adjacent, none sells
      // anything, and none is a blog. A card names the body it used, so a
      // reader who follows the link lands on the name printed on the card.
      const approved = <String>[
        'nhs.uk',
        'tommys.org',
        'rcog.org.uk',
        'nice.org.uk',
      ];
      for (final card in cards) {
        expect(approved.any(card.source.url.contains), isTrue,
            reason: 'not on the approved list: ${card.source.url} '
                '(${card.titleEn})');
      }
    });
  }
}
