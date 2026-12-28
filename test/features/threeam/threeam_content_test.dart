import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/threeam/threeam_content.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/threeam/threeam_model.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/threeam/threeam_strings.dart';

/// The rules this content has to keep, checked rather than remembered.
///
/// The list is health content read by a frightened woman at 3am, so the bar is
/// provenance and plainness: every entry names a page from the four allowed
/// bodies and the day it was read, every entry is in both languages, the Arabic
/// is Arabic and carries no Latin script, no block is a paragraph, and the
/// "when to call" answer always tells her to call.
void main() {
  final arabic = RegExp(r'[\u0600-\u06FF]');
  final latin = RegExp(r'[A-Za-z]');

  test('the list is twenty to thirty questions, and both halves are covered',
      () {
    expect(threeAmEntries.length, greaterThanOrEqualTo(20));
    expect(threeAmEntries.length, lessThanOrEqualTo(30));
    expect(threeAmEntriesFor(ThreeAmStage.pregnancy), isNotEmpty);
    expect(threeAmEntriesFor(ThreeAmStage.afterBirth), isNotEmpty);
  });

  test('the questions that frighten a woman at night are all there', () {
    // Named, not counted: a list that kept its length while losing the entry
    // about bleeding would pass a count and fail a woman.
    const required = [
      'bleeding',
      'movements',
      'headache',
      'fever',
      'vomiting',
      'fluid',
      'stomach-pain',
      'fall',
      'tightenings',
      'leg',
      'mind',
      'bleeding-after',
      'fever-after',
      'mind-after',
    ];
    for (final id in required) {
      expect(threeAmEntryById(id), isNotNull, reason: 'no entry for $id');
    }
  });

  test('ids are unique and every id resolves', () {
    final seen = <String>{};
    for (final entry in threeAmEntries) {
      expect(seen.add(entry.id), isTrue, reason: 'duplicate id ${entry.id}');
      expect(threeAmEntryById(entry.id), same(entry));
    }
    expect(threeAmEntryById('no-such-entry'), isNull);
  });

  test('every entry is written in both languages', () {
    for (final entry in threeAmEntries) {
      expect(entry.questionEn.trim(), isNotEmpty);
      expect(entry.questionAr.trim(), isNotEmpty);
      expect(arabic.hasMatch(entry.questionAr), isTrue,
          reason: '${entry.id} Arabic question is not Arabic');
      expect(latin.hasMatch(entry.questionAr), isFalse,
          reason: '${entry.id} Arabic question mixes Latin script');
      for (final lang in ['en', 'ar']) {
        expect(entry.usually(lang), isNotEmpty, reason: '${entry.id} $lang');
        expect(entry.tonight(lang), isNotEmpty, reason: '${entry.id} $lang');
        expect(entry.call(lang), isNotEmpty, reason: '${entry.id} $lang');
        expect(entry.question(lang).trim(), isNotEmpty);
        expect(entry.checked(lang).trim(), isNotEmpty);
      }
      for (final line in entry.usuallyAr +
          entry.tonightAr +
          entry.callAr +
          [entry.questionAr]) {
        expect(arabic.hasMatch(line), isTrue,
            reason: '${entry.id} Arabic line is not Arabic: $line');
        expect(latin.hasMatch(line), isFalse,
            reason: '${entry.id} Arabic line mixes Latin script: $line');
      }
      for (final line in entry.usuallyEn +
          entry.tonightEn +
          entry.callEn +
          [entry.questionEn]) {
        expect(arabic.hasMatch(line), isFalse,
            reason: '${entry.id} English line carries Arabic: $line');
      }
    }
  });

  test('no block is a paragraph: at most three short lines each', () {
    // The owner's rule: text past a few lines splits. A block is one idea, so
    // it is one to three lines, and no single line is longer than a few lines
    // of a phone at the body size the theme sets.
    for (final entry in threeAmEntries) {
      for (final lines in [
        entry.usuallyEn,
        entry.usuallyAr,
        entry.tonightEn,
        entry.tonightAr,
        entry.callEn,
        entry.callAr,
      ]) {
        expect(lines.length, greaterThanOrEqualTo(1), reason: entry.id);
        expect(lines.length, lessThanOrEqualTo(3),
            reason: '${entry.id} has a block of ${lines.length} lines');
        for (final line in lines) {
          expect(line.length, lessThanOrEqualTo(180),
              reason: '${entry.id} has a line of ${line.length} characters');
        }
      }
    }
  });

  test('every entry says call, and the emergency level says an ambulance', () {
    // Every entry has to send her to a person. The three urgent levels have to
    // use the word for a call; the next-appointment level may say speak or
    // mention, because for that answer a call would be the wrong instruction.
    const callEn = ['call', 'phone', 'dial'];
    const callAr = ['اتصلي', 'اتصل'];
    const anyEn = ['call', 'phone', 'speak', 'talk', 'tell', 'mention', 'ask'];
    const anyAr = ['اتصلي', 'تكلمي', 'قولي', 'اذكري', 'اسألي', 'اطلبي'];
    for (final entry in threeAmEntries) {
      // The level line is part of the block: it is the first thing in it, and
      // it is where the instruction to call now lives.
      final calls = [
        ta(
          switch (entry.level) {
            CallLevel.emergency => 'level_emergency',
            CallLevel.maternityNow => 'level_maternity',
            CallLevel.today => 'level_today',
            CallLevel.nextVisit => 'level_next',
          },
          'en',
        ),
        ...entry.callEn,
      ].join(' ').toLowerCase();
      final callsAr = [
        ta(
          switch (entry.level) {
            CallLevel.emergency => 'level_emergency',
            CallLevel.maternityNow => 'level_maternity',
            CallLevel.today => 'level_today',
            CallLevel.nextVisit => 'level_next',
          },
          'ar',
        ),
        ...entry.callAr,
      ].join(' ');
      final urgent = entry.level != CallLevel.nextVisit;
      final wantedEn = urgent ? callEn : anyEn;
      final wantedAr = urgent ? callAr : anyAr;
      expect(wantedEn.any(calls.contains), isTrue,
          reason: '${entry.id} never sends her to a person');
      expect(wantedAr.any(callsAr.contains), isTrue,
          reason: '${entry.id} never sends her to a person in Arabic');
      if (entry.level == CallLevel.emergency) {
        // The number itself left the copy when the app stopped assuming she is
        // in the UK. An emergency entry now says "call an ambulance", which is
        // true everywhere, and the number is printed once from the country she
        // chose. A digit in this line would be right in one country and wrong
        // in the rest.
        expect(calls.contains('ambulance'), isTrue,
            reason: '${entry.id} is an emergency without the ambulance');
        expect(callsAr.contains('الإسعاف'), isTrue,
            reason: '${entry.id} is an emergency without the ambulance in Arabic');
        expect(RegExp(r'\d{3}').hasMatch(calls), isFalse,
            reason: '${entry.id} still carries a number that is only right in one country');
      }
    }
  });

  test('every page comes from the four bodies, and none from anywhere else',
      () {
    for (final entry in threeAmEntries) {
      final host = Uri.parse(entry.source.url).host.toLowerCase();
      final allowed = threeAmSourceHosts.any(
        (body) => host == body || host.endsWith('.$body'),
      );
      expect(allowed, isTrue,
          reason: '${entry.id} cites $host, which is not on the list');
      expect(entry.source.url.startsWith('https://'), isTrue,
          reason: '${entry.id} cites a page that is not https');
      expect(entry.source.label.trim(), isNotEmpty);
      expect(entry.source.labelAr.trim(), isNotEmpty,
          reason: '${entry.id} has no Arabic name for its source');
      expect(arabic.hasMatch(entry.source.labelAr), isTrue);
    }
    // The list closes at four bodies, not four pages: many entries come from
    // many pages of the same four. The index prints what is actually cited, so
    // the printed list cannot drift from the entries.
    final cited = threeAmCitedSources();
    expect(cited.length, greaterThanOrEqualTo(3));
    final hosts = <String>{};
    for (final source in cited) {
      final host = Uri.parse(source.url).host.toLowerCase();
      hosts.add(threeAmSourceHosts.firstWhere(
        (body) => host == body || host.endsWith('.$body'),
        orElse: () => host,
      ));
      expect(threeAmEntries.any((e) => e.source.url == source.url), isTrue);
    }
    expect(hosts.length, lessThanOrEqualTo(threeAmSourceHosts.length));
    for (final host in hosts) {
      expect(threeAmSourceHosts.contains(host), isTrue,
          reason: '$host is not one of the four bodies');
    }
  });

  test('the date each page was read is written the same way everywhere', () {
    final dateEn = RegExp(r'^\d{1,2} [A-Z][a-z]{2} \d{4}$');
    final dateAr = RegExp(r'^\d{1,2} [\u0600-\u06FF]+ \d{4}$');
    final first = threeAmEntries.first;
    for (final entry in threeAmEntries) {
      expect(dateEn.hasMatch(entry.checkedEn), isTrue,
          reason: '${entry.id} checked-on is not a date: ${entry.checkedEn}');
      expect(dateAr.hasMatch(entry.checkedAr), isTrue,
          reason: '${entry.id} Arabic checked-on is not a date: '
              '${entry.checkedAr}');
      expect(entry.checkedEn, first.checkedEn,
          reason: '${entry.id} was checked on a different day');
    }
  });

  test('every danger card the feature points at still exists', () {
    // The pointer, not a copy: if the app rewords a red flag, this goes red
    // instead of the app showing two versions of the same rule.
    for (final id in RedFlagId.values) {
      expect(redFlagCard(id, spec.redFlags), isNotNull,
          reason: 'the danger card for $id is not in spec.redFlags');
    }
    for (final entry in threeAmEntries) {
      final id = entry.redFlag;
      if (id == null) continue;
      final card = redFlagFor(id);
      expect(card, isNotNull, reason: '${entry.id} points at a missing card');
      expect(card!.titleEn.trim(), isNotEmpty);
      expect(card.body('ar').trim(), isNotEmpty);
    }
  });

  test('one urgency level per screen, and the reused card never contradicts it',
      () {
    // The rule the owner set after seeing the first render: the entry states
    // the level once, and a reused danger card may not state a different one on
    // the same screen. A card is only printed in full where its own words agree;
    // where it is softer, the screen names it and says so in one sentence.
    const softer = {'bleeding', 'movements', 'swelling'};
    final found = <String>{};
    for (final entry in threeAmEntries) {
      final id = entry.redFlag;
      if (id == null) {
        expect(entry.cardLevel, isNull,
            reason: '${entry.id} declares a card level but no card');
        continue;
      }
      final cardLevel = entry.cardLevel;
      expect(cardLevel, isNotNull,
          reason: '${entry.id} reuses a card without saying what it states');
      // A card stronger than the entry would be the entry being too soft, so
      // the entry is raised to meet it instead of the screen explaining it.
      expect(callLevelRank(cardLevel!), greaterThanOrEqualTo(callLevelRank(entry.level)),
          reason: '${entry.id} is softer than the card it reuses');
      if (cardLevel != entry.level) found.add(entry.id);
    }
    expect(found, softer,
        reason: 'the entries whose card is softer than the entry changed');
    // And a card that disagrees is not printed on that entry at all: the screen
    // carries one answer, and no sentence about the app's own cards.
    expect(threeAmStrings.containsKey('card_softer'), isFalse,
        reason: 'the meta-sentence about the app\'s cards is back');
  });

  test('no body line carries an urgency word unless it is conditional', () {
    // The rule, checked in both languages rather than in the one I happened to
    // open: the level is said once, in the level line. A body line may carry an
    // urgency word only when it is a conditional escalation ("if you also have
    // pain in your shoulder, call 999"), because that is a different trigger and
    // not a second opinion about the same situation.
    final urgencyEn = RegExp(
        r'\b(now|today|tonight|immediately|urgently|urgent|straight away|at once|as soon as)\b',
        caseSensitive: false);
    final urgencyAr = RegExp('(الآن|اليوم|الليلة|فوراً|فورا|حالاً|حالا|مباشرة|بأسرع)');
    final conditionalEn = RegExp(r'\b(if|unless|when)\b', caseSensitive: false);
    final conditionalAr = RegExp('(إن|اذا|إذا|وإن|لو|حين)');
    for (final entry in threeAmEntries) {
      for (final line in entry.usuallyEn + entry.tonightEn + entry.callEn) {
        if (!urgencyEn.hasMatch(line)) continue;
        expect(conditionalEn.hasMatch(line), isTrue,
            reason: '${entry.id} states a level inside a body line: $line');
      }
      for (final line in entry.usuallyAr + entry.tonightAr + entry.callAr) {
        if (!urgencyAr.hasMatch(line)) continue;
        expect(conditionalAr.hasMatch(line), isTrue,
            reason: '${entry.id} states a level inside an Arabic body line: '
                '$line');
      }
    }
  });

  test('only the when-to-call block tells her to ring anybody', () {
    // The same fault as a level word, one level up: a second call instruction
    // in another block, naming a different person. The doing block is for the
    // doing; the calling happens once, in the block whose first line names
    // every contact. Checked in both languages.
    final callEn = RegExp(r'\b(call|calls|calling|phone|ring)\b', caseSensitive: false);
    final callAr = RegExp('(اتصلي|اتصل|نتصل|هاتفي)');
    for (final entry in threeAmEntries) {
      for (final line in entry.usuallyEn + entry.tonightEn) {
        expect(callEn.hasMatch(line), isFalse,
            reason: '${entry.id} tells her to call outside the call block: '
                '$line');
      }
      for (final line in entry.usuallyAr + entry.tonightAr) {
        expect(callAr.hasMatch(line), isFalse,
            reason: '${entry.id} tells her to call outside the call block in '
                'Arabic: $line');
      }
    }
  });

  test('the level is said once, and not repeated in the body', () {
    for (final entry in threeAmEntries) {
      final labels = [
        for (final lang in ['en', 'ar'])
          ta(
            switch (entry.level) {
              CallLevel.emergency => 'level_emergency',
              CallLevel.maternityNow => 'level_maternity',
              CallLevel.today => 'level_today',
              CallLevel.nextVisit => 'level_next',
            },
            lang,
          ),
      ];
      for (final lang in ['en', 'ar']) {
        for (final line in entry.usually(lang) +
            entry.tonight(lang) +
            entry.call(lang)) {
          for (final label in labels) {
            expect(line.contains(label), isFalse,
                reason: '${entry.id} repeats the level inside its body: $line');
          }
        }
      }
    }
  });

  test('the strings exist in both languages, and the Arabic is Arabic', () {
    for (final row in threeAmStrings.entries) {
      final en = row.value['en'];
      final ar = row.value['ar'];
      expect(en, isNotNull, reason: '${row.key} has no English');
      expect(ar, isNotNull, reason: '${row.key} has no Arabic');
      expect(en!.trim(), isNotEmpty);
      expect(ar!.trim(), isNotEmpty);
      expect(arabic.hasMatch(ar), isTrue,
          reason: '${row.key} Arabic is not Arabic: $ar');
      expect(latin.hasMatch(ar), isFalse,
          reason: '${row.key} Arabic mixes Latin script: $ar');
    }
    // A missing key returns the key, which would show on a screen. Every key
    // the pages ask for is checked here.
    const used = [
      'title',
      'intro',
      'intro_list',
      'search_hint',
      'search_none',
      'search_none_call',
      'section_pregnant',
      'section_after',
      'section_after_first',
      'block_usually',
      'block_tonight',
      'block_call',
      'level_emergency',
      'level_maternity',
      'level_today',
      'level_next',
      'emergency_label',
      'urgent_label',
      'emergency_elsewhere',
      'source_from',
      'checked',
      'sources_title',
      'sources_note',
      'not_diagnosis',
      'offline',
      'all_questions',
      'tile_title',
      'tile_body',
    ];
    for (final key in used) {
      expect(threeAmStrings.containsKey(key), isTrue, reason: 'no key $key');
      expect(ta(key, 'en'), isNot(key));
      expect(ta(key, 'ar'), isNot(key));
    }
  });
}
