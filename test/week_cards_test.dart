// The card rules, tested rather than trusted.
//
// A card that cannot name its source is a claim this app cannot keep, and a
// card that makes two points is the thing the owner named as the fault. Both
// are cheap to check here and impossible to check by reading a hundred cards.

import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/checklist.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/shared_sets.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/standing_cards.dart';
import 'package:pregnancytrackerdaybydaycalculator/spec.dart';

void main() {
  final weeks = spec.weeks.where((w) => w.cards.isNotEmpty).toList();

  test('the weeks that have cards are the ones that were written', () {
    expect(weeks.map((w) => w.weekNumber), containsAll(<int>[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 21, 22, 23]));
  });

  test('every pointer points at something that exists', () {
    // A card may open a week, a set, a guide section or a line of the
    // appointments list. Every one of those is a name typed into a data file,
    // and a name that resolves to nothing is a blank screen with no error: the
    // guide renders empty, the week opens with no cards. That is a silent wrong
    // rather than a loud one, which is the kind this suite is for.
    //
    // The rule is the pointer guard one level up: a card may only point at
    // something that exists, and the failure names the card and the missing id
    // so the message says which card is broken rather than that something is.
    final sectionIds = {for (final section in spec.sections) section.id};
    final checkIds = {for (final item in prenatalChecklist) item.id};
    final setIds = sharedSets.keys.toSet();
    final weeksWithCards = {
      for (final week in spec.weeks)
        if (week.cards.isNotEmpty) week.weekNumber,
    };
    for (final week in spec.weeks) {
      for (final card in week.cards) {
        final where = 'week ${week.weekNumber}, "${card.titleEn}"';
        if (card.opensSection != null) {
          expect(sectionIds, contains(card.opensSection),
              reason: '$where opens the guide section '
                  '"${card.opensSection}", which app_spec does not have');
        }
        if (card.opensCheck != null) {
          expect(checkIds, contains(card.opensCheck),
              reason: '$where opens the appointments line '
                  '"${card.opensCheck}", which the checklist does not have');
        }
        if (card.opensSet != null) {
          expect(setIds, contains(card.opensSet),
              reason: '$where opens the set "${card.opensSet}", which '
                  'shared_sets.dart does not have');
        }
        if (card.opensWeek != null) {
          expect(weeksWithCards, contains(card.opensWeek),
              reason: '$where opens week ${card.opensWeek}, which has no cards');
        }
      }
    }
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


  test('a pointer card does not restate the dates it points at', () {
    // Three weeks carried the whooping cough window in their own words, and the
    // checklist owns that window. A card that points at a checklist line names
    // no window of its own: the page prints the checklist's label instead.
    final window = RegExp(r'\b\d+\s*(?:to|and|-)\s*\d+\s*weeks?\b',
        caseSensitive: false);
    for (final week in weeks) {
      for (final card in week.cards.where((c) => c.opensCheck != null)) {
        expect(window.hasMatch(card.bodyEn), isFalse,
            reason: 'pointer restates a window: ${card.titleEn}');
        expect(card.opensSection, isNotNull,
            reason: 'pointer with nowhere to go: ${card.titleEn}');
      }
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

    test('week ${week.weekNumber}: no card restates a window the appointments page owns',
        () {
      // The appointments page owns the weeks: it is the one place corrected
      // when NICE or the NHS changes a date, and a card that restates a window
      // drifts from it silently. That is what happened when the dating scan
      // moved from 8 to 14 weeks to 11 to 14.
      //
      // What the rule measures is the window, not any number. A card that says
      // "take folic acid to 12 weeks" is advice with a week attached and no
      // appointment at all; a card that says the vaccine runs 16 to 32 is a
      // second copy of a line the checklist already carries. The windows are
      // read from the checklist, so the rule and the page cannot disagree about
      // which windows exist.
      // Three cards name a week that is not their own and are right to: they
      // are the exceptions the rule cannot see, not a list to grow. If a fourth
      // arrives, the card is usually the thing to change, not this set.
      const namesAnotherWeek = <String>{
        // The refer-yourself page's own line: the first appointment by 10
        // weeks, said in week 1 where she has not referred herself yet.
        'The first appointment by 10 weeks',
        // Week 22's catch-up card: the scan window has passed, and the card
        // names it so she can tell whether hers was missed.
        'The 20-week scan, if you have not had it',
        // Iron is checked at booking and again around 28 weeks. The 28 is a
        // test, not an appointment, and it collides with the appointment the
        // checklist carries at the same week.
        'Iron is checked twice',
      };
      final owned = <(int, int)>[
        for (final item in prenatalChecklist)
          if (_window('${item.labelEn} ${item.bodyEn}') != null)
            _window('${item.labelEn} ${item.bodyEn}')!,
      ];
      for (final card in cards.where((c) => c.group == CardGroup.appointments)) {
        if (namesAnotherWeek.contains(card.titleEn)) continue;
        final text = '${card.titleEn} ${card.bodyEn}';
        final numbers = _numbers(text);
        final mentioned = <(int, int)>[
          for (final (start, end) in owned)
            if (numbers.contains(start) &&
                (start == end || numbers.contains(end)))
              (start, end),
        ];
        if (mentioned.isEmpty) continue;
        final inside = mentioned.any(
            (w) => week.weekNumber >= w.$1 && week.weekNumber <= w.$2);
        expect(inside, isTrue,
            reason: 'week ${week.weekNumber}: "${card.titleEn}" restates '
                '${mentioned.map((w) => '${w.$1} to ${w.$2}').join(', ')}, '
                'which does not cover this week');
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

/// The week a checklist line names, as a closed range. "weeks 11 to 14",
/// "by week 10", "from 18 weeks", "around week 28" all read.
(int, int)? _window(String line) {
  final numbers = _numbers(line);
  if (numbers.isEmpty) return null;
  return (numbers.reduce((a, b) => a < b ? a : b),
      numbers.reduce((a, b) => a > b ? a : b));
}

/// The week numbers a card actually writes, not every digit in it. "10
/// appointments and 2 scans" carries no week; "by week 10" and "16 to 32
/// weeks" do.
Set<int> _numbers(String text) {
  final out = <int>{};
  final rx = RegExp(
    r'weeks?\s*(\d+)\s*(?:to|-|and)\s*(\d+)'   // "weeks 16 to 32"
    r'|(\d+)\s*(?:to|-|and)\s*(\d+)\s*weeks?'   // "16 to 32 weeks"
    r'|weeks?\s*(\d+)'                            // "week 10"
    r'|(\d+)\s*weeks?',                           // "10 weeks"
    caseSensitive: false,
  );
  for (final m in rx.allMatches(text)) {
    for (var i = 1; i <= 6; i++) {
      if (m.group(i) != null) out.add(int.parse(m.group(i)!));
    }
  }
  return out;
}
