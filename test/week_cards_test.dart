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
    // Every week from one to twenty-seven. The list said one to seventeen and
    // then twenty-one, so eighteen to twenty could have lost their cards and
    // this test would still have passed.
    expect(
        weeks.map((w) => w.weekNumber),
        containsAll(<int>[
          1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, //
          18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28,
        ]));
  });

  test('a week headline is a fact, never a vaccine and never a command', () {
    // The All weeks list is how she finds her way through forty-two weeks, so
    // the line under each number is that week's headline. Two kinds of line
    // broke it: a vaccine, which made the week read as being about a jab, and
    // a command, which made it read as an order to her rather than as
    // something happening in the pregnancy. Both are checked in both languages
    // so a week written next month cannot bring either one back.
    //
    // The positive half of the rule, that the headline is the week's fact
    // about the baby or her body, is not something a test can judge. What it
    // can judge is the two shapes the fault took, and those are asserted. The
    // word lists are the guard's own vocabulary: a headline that opens with a
    // command the list does not know would pass, so the list is the part to
    // extend when a week trips it wrongly.
    const vaccineEn = <String>[
      'vaccine', 'vaccination', 'jab', 'immunisation', 'immunization',
      'injection',
    ];
    const vaccineAr = <String>['لقاح', 'تطعيم', 'تحصين', 'إبرة'];
    const commandEn = <String>{
      'add', 'arrange', 'ask', 'attend', 'avoid', 'book', 'call', 'carry',
      'check', 'choose', 'come', 'consider', 'contact', 'count', 'cut',
      'decide', 'discuss', 'do', 'dont', 'drink', 'eat', 'enjoy', 'get', 'go',
      'keep', 'know', 'learn', 'let', 'lie', 'listen', 'look', 'make',
      'measure', 'monitor', 'notice', 'pack', 'plan', 'prepare', 'put', 'read',
      'record', 'remember', 'report', 'rest', 'ring', 'say', 'see', 'sit',
      'sleep', 'speak', 'start', 'stay', 'stop', 'take', 'talk', 'tell',
      'think', 'track', 'try', 'use', 'walk', 'watch', 'wear', 'write',
    };
    const commandAr = <String>{
      'ابدئي', 'ابدأي', 'اتصلي', 'اجلسي', 'احجزي', 'احسبي', 'احضري', 'احصي',
      'احرصي', 'احملي', 'اختاري', 'ارتحي', 'ارقدي', 'اسألي', 'استخدمي',
      'استلقي', 'اسمعي', 'اشربي', 'اطلبي', 'اطمئني', 'اعرضي', 'اعرفي',
      'اعملي', 'افحصي', 'افعلي', 'اقرئي', 'اكتبي', 'انتبهي', 'انظري',
      'اهتمي', 'بادري', 'تابعي', 'تأكدي', 'تجنبي', 'تحدثي', 'توقفي',
      'جهزي', 'حددي', 'خذي', 'راقبي', 'راجعي', 'رتبي', 'ركزي', 'زوري',
      'ساعدي', 'سجلي', 'شاهدي', 'ضعي', 'عدي', 'فكري', 'قولي', 'قيسي',
      'كلمي', 'كلي', 'كرري', 'لاحظي', 'مارسي', 'ناقشي', 'نامي',
    };

    // The guard proves itself on the two lines it was written for, so a
    // mistake in the lists shows up here rather than in a week written later.
    expect(_headline('Week 22: the whooping cough vaccine').toLowerCase(),
        contains('vaccine'));
    expect(commandEn.contains(_firstWord('know the movement pattern')), isTrue);
    expect(commandAr.contains(_firstWord('اعرفي نمط الحركة')), isTrue);

    // Only the weeks that have cards. The other weeks are greyed in the list
    // and carry a placeholder title nobody has written yet, and a guard that
    // reached them would be asking for a sourced fact for a week that does not
    // exist: the test would then be driving the product. A headline arrives
    // with the cards that earn it, so the week that gets written next is
    // covered the moment it has cards.
    final written = spec.weeks
        .where((w) => w.phase == WeekPhase.pregnancy && w.cards.isNotEmpty)
        .toList();
    expect(written.length, 42,
        reason: 'forty-two weeks are written; when a week is written, add '
            'it here and this guard covers it');

    for (final week in written) {
      for (final lang in <String>['en', 'ar']) {
        final headline = _headline(week.title(lang));
        final where = 'week ${week.weekNumber} ($lang) "$headline"';
        expect(headline, isNotEmpty, reason: '$where has no headline');

        if (lang == 'en') {
          final lower = headline.toLowerCase();
          for (final word in vaccineEn) {
            expect(lower.contains(word), isFalse,
                reason: '$where names a vaccine. The headline is the week, '
                    'not the jab that happens in it');
          }
          expect(commandEn.contains(_firstWord(lower)), isFalse,
              reason: '$where opens with a command. The headline is a fact '
                  'about the baby or her body, not an instruction to her');
        } else {
          for (final word in vaccineAr) {
            expect(headline.contains(word), isFalse,
                reason: '$where names a vaccine. The headline is the week, '
                    'not the jab that happens in it');
          }
          expect(commandAr.contains(_firstWord(headline)), isFalse,
              reason: '$where opens with a command. The headline is a fact '
                  'about the baby or her body, not an instruction to her');
        }
      }
    }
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
      // It lives in week 5 alone. Eight copies of "the symptoms are the same
      // as week 4" across weeks 5 to 12 said one thing eight times, and a
      // reader going week by week met the same paragraph again with nothing
      // to tell her she had read it. One card, in the week it starts to be
      // true, naming the weeks it covers.
      final sharesWeekFour =
          week.phase == WeekPhase.pregnancy && week.weekNumber == 5;
      if (!sharesWeekFour) return;
      expect(cards.where((c) => c.opensWeek == 4), isNotEmpty,
          reason: 'week ${week.weekNumber} has no card opening the week 4 set');
    });

    test('week ${week.weekNumber}: no two cards say the same thing', () {
      final titles = cards.map((c) => c.titleEn).toList();
      expect(titles.toSet().length, titles.length);
    });

    test('week ${week.weekNumber}: the sources are on the approved list', () {
      // Five bodies, and the list closes at five: the NHS, Tommy's, the RCOG,
      // NICE and the ACOG. The first four are UK clinical or clinical-adjacent;
      // the ACOG is the American college of obstetricians, added on 27 December
      // 2026 because the week 27 source pack used it for the questions the NHS
      // and Tommy's answer only in passing (sex in pregnancy, desire). None of
      // the five sells anything and none is a blog. A card names the body it
      // used, so a reader who follows the link lands on the name on the card.
      //
      // THE ACOG RULE, and it is the condition of the fifth name being here.
      // The ACOG speaks for American practice. Where it differs from the NHS on
      // anything carrying a number, a date, a schedule, a dose, a threshold or
      // a route to care, the NHS wins and the ACOG does not appear at all: a
      // woman in Britain following an American schedule is worse off than a
      // woman with no card. The ACOG is used for what is true of bodies rather
      // than of health systems - desire, sex, recovery, what an operation does
      // to a pelvic floor. A sixth body has to argue with this paragraph.
      //
      // THE GOV.UK ARGUMENT, added 28 December 2026 for the Maternity
      // Allowance card, and it is not a sixth clinical body. GOV.UK is the
      // government's own service and the only publisher of the benefit rules:
      // the NHS week 26 page says a woman "may be able to claim from now on"
      // and carries neither the 26-week start, the 39-week length nor the MA1
      // form, so a card about money that cited a clinical page for a claim
      // rule would be citing the page that does not say it. It is allowed for
      // money, leave and registration rules only, never for anything clinical:
      // where a card makes a clinical claim, the five bodies above still own
      // it, and a gov.uk link never stands in for one of them.
      const approved = <String>[
        'nhs.uk',
        'tommys.org',
        'rcog.org.uk',
        'nice.org.uk',
        'acog.org',
        'gov.uk',
      ];
      for (final card in cards) {
        expect(approved.any(card.source.url.contains), isTrue,
            reason: 'not on the approved list: ${card.source.url} '
                '(${card.titleEn})');
      }
    });
  }
  test('every week from 29 to 42 has cards attached', () {
    // The silent failure this catches: a week file can exist, compile, and
    // never be attached to its Week entry. The page then shows a week with no
    // cards, every other test in this file passes because they loop over the
    // cards that are attached, and the only sign is a thinner page.
    for (final w in spec.weeks) {
      if (w.phase != WeekPhase.pregnancy) continue;
      if (w.weekNumber < 29 || w.weekNumber > 42) continue;
      expect(w.cards, isNotEmpty,
          reason: 'week ${w.weekNumber} has a file but no cards attached');
    }
  });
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

/// The part of a week's title after the colon: the headline the All weeks
/// list prints under the number.
String _headline(String title) {
  final colon = title.indexOf(':');
  return (colon == -1 ? title : title.substring(colon + 1)).trim();
}

/// The first word of a headline with Arabic diacritics and any punctuation
/// taken off, so "عدّي" and "عدي" are one word to the guard.
String _firstWord(String text) {
  final bare = text.replaceAll(RegExp(r'[\u064B-\u0652\u0670\u0640]'), '');
  final first = bare.split(RegExp(r'\s+')).first;
  return first
      .replaceAll(RegExp(r'^[^A-Za-z\u0621-\u064A]+'), '')
      .replaceAll(RegExp(r'[^A-Za-z\u0621-\u064A]+$'), '')
      .toLowerCase();
}
