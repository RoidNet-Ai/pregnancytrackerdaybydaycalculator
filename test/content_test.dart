import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/l10n/strings.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/spec.dart';

void main() {
  test('content is substantial in both languages', () {
    expect(spec.sections.length, greaterThanOrEqualTo(4));
    expect(spec.itemCount, greaterThanOrEqualTo(28));
    for (final section in spec.sections) {
      expect(section.items.length, greaterThanOrEqualTo(4),
          reason: 'section ${section.id} is thin');
      expect(section.titleEn.trim(), isNotEmpty);
      expect(section.titleAr.trim(), isNotEmpty);
      for (final item in section.items) {
        expect(item.titleEn.trim(), isNotEmpty);
        expect(item.titleAr.trim(), isNotEmpty);
        expect(item.bodyEn.trim().length, greaterThan(60),
            reason: '${item.titleEn} English body is too short');
        expect(item.bodyAr.trim().length, greaterThan(40),
            reason: '${item.titleAr} Arabic body is too short');
        expect(RegExp(r'[\u0600-\u06FF]').hasMatch(item.titleAr), isTrue,
            reason: '${item.titleEn} Arabic title is not Arabic');
      }
    }
  });

  // The boundary that went red at midnight UTC: a runner on 19 December at
  // 23:56 checking a date of 20 December. The date is right where it was
  // written, so the check must pass there.
  test('a date-only value gets a day of slack for the runner timezone', () {
    final now = DateTime(2026, 12, 19, 23, 56);
    expect(isDateAheadOfToday(DateTime(2026, 12, 20), now: now), isFalse,
        reason: 'tomorrow on the runner is today where it was written');
    expect(isDateAheadOfToday(DateTime(2026, 12, 19), now: now), isFalse);
    expect(isDateAheadOfToday(DateTime(2026, 12, 18), now: now), isFalse,
        reason: 'a date in the past is never ahead');
    expect(isDateAheadOfToday(DateTime(2026, 12, 21), now: now), isTrue,
        reason: 'two days ahead is a real mistake, not a timezone');
    // The same value with the clock at a different hour of the same day is the
    // same answer, because the comparison is date against date.
    expect(isDateAheadOfToday(DateTime(2026, 12, 20), now: DateTime(2026, 12, 19, 0, 1)), isFalse);
    expect(isDateAheadOfToday(DateTime(2026, 12, 20), now: DateTime(2026, 12, 20, 23, 59)), isFalse);
  });

  test('the food list carries a source and a date for every row', () {
    if (spec.foods.isEmpty) return;
    // This is a safety list, so the contract is provenance rather than a count:
    // every row names a body it came from, and the page says when it was last
    // read against them.
    expect(spec.foodsReviewedOn, isNotNull,
        reason: 'the food page has no reviewed-on date to show');
    // Date against date, with a day of slack for the runner's timezone: a
    // reviewed-on date that is right where the app is written must not fail on
    // a machine that is still on yesterday.
    expect(isDateAheadOfToday(spec.foodsReviewedOn!), isFalse,
        reason: 'the reviewed-on date is in the future');
    const known = {
      'https://www.nhs.uk/pregnancy/keeping-well/foods-to-avoid/',
      'https://www.tommys.org/pregnancy-information/im-pregnant/nutrition-in-pregnancy/foods-avoid-pregnancy',
    };
    for (final food in spec.foods) {
      expect(food.sources, isNotEmpty,
          reason: '${food.nameEn} states a rule with no source');
      for (final source in food.sources) {
        expect(known.contains(source.url), isTrue,
            reason: '${food.nameEn} cites a page that was not read: ${source.url}');
      }
      expect(food.nameEn.trim(), isNotEmpty);
      expect(RegExp(r'[\u0600-\u06FF]').hasMatch(food.nameAr), isTrue,
          reason: '${food.nameEn} Arabic name is not Arabic');
      expect(food.noteEn.trim().length, greaterThan(20),
          reason: '${food.nameEn} has no usable English sentence');
      expect(food.noteAr.trim().length, greaterThan(15),
          reason: '${food.nameEn} has no usable Arabic sentence');
      expect(RegExp(r'[\u0600-\u06FF]').hasMatch(food.noteAr), isTrue,
          reason: '${food.nameEn} Arabic sentence is not Arabic');
    }
  });

  test('the programme is a real plan, and the dating weeks say why they are thin', () {
    if (spec.weeks.isEmpty) return;
    expect(spec.weeks.length, greaterThanOrEqualTo(8));
    for (final week in spec.weeks) {
      // Weeks 1 to 3 are the dating weeks: the period, the days before
      // ovulation, fertilisation. There is no appointment to book, no test to
      // take and nothing to avoid that the first card has not already said. An
      // action written to fill the card would be the one thing this plan must
      // not do, so those three weeks carry none and this test says so out loud
      // rather than letting a rule about every week be quietly ignored.
      final dating = week.phase == WeekPhase.pregnancy && week.weekNumber <= 3;
      if (dating) {
        expect(week.steps, isEmpty,
            reason: 'dating week ${week.weekNumber} carries an action it does not have');
        continue;
      }
      // Every other week, pregnancy and recovery alike, has at least three
      // things in it. A week that carries fewer is a week where the plan has
      // nothing to say, which is the state this app was rebuilt to leave.
      expect(week.steps.length, greaterThanOrEqualTo(3),
          reason: 'week ${week.weekNumber} has only ${week.steps.length} step(s)');
      for (final step in week.steps) {
        expect(step.titleEn.trim(), isNotEmpty);
        expect(step.titleAr.trim(), isNotEmpty);
        expect(RegExp(r'[\u0600-\u06FF]').hasMatch(step.titleAr), isTrue,
            reason: 'week ${week.weekNumber} has a step whose Arabic is not Arabic');
      }
    }
  });

  test('the log records something and the report has a shape', () {
    if (spec.logFields.isEmpty) return;
    expect(spec.logFields.length, greaterThanOrEqualTo(2));
    for (final field in spec.logFields) {
      expect(field.labelEn.trim(), isNotEmpty);
      expect(field.labelAr.trim(), isNotEmpty);
      if (field.kind.name == 'choice') {
        expect(field.choices.length, greaterThanOrEqualTo(2));
      }
    }
  });

  test('sources and disclaimer are present and specific', () {
    expect(spec.sources.length, greaterThanOrEqualTo(3));
    for (final source in spec.sources) {
      expect(source.url.startsWith('https://'), isTrue);
    }
    expect(spec.disclaimerEn.length, greaterThan(80));
    expect(spec.disclaimerAr.length, greaterThan(60));
    expect(spec.redFlags.length, greaterThanOrEqualTo(3));
  });

  test('no Arabic-Indic digits in content', () {
    final digits = RegExp(r'[\u0660-\u0669\u06F0-\u06F9]');
    for (final section in spec.sections) {
      for (final item in section.items) {
        expect(digits.hasMatch(item.bodyAr), isFalse, reason: item.titleEn);
      }
    }
    // The week content follows the same rule as everything else: the number is
    // formatted by the format module, so a digit typed into Arabic copy is a
    // second, competing way to write a number. It is easy to do without
    // noticing - a count written straight into an Arabic sentence looks
    // correct on the screen and is the wrong digit everywhere else.
    for (final week in spec.weeks) {
      expect(digits.hasMatch(week.titleAr), isFalse,
          reason: 'week ${week.weekNumber} title carries an Arabic-Indic digit');
      expect(digits.hasMatch(week.bodyAr), isFalse,
          reason: 'week ${week.weekNumber} body carries an Arabic-Indic digit');
      expect(digits.hasMatch(week.sizeAr), isFalse,
          reason: 'week ${week.weekNumber} size carries an Arabic-Indic digit');
      for (final step in week.steps) {
        expect(digits.hasMatch(step.titleAr), isFalse,
            reason: 'week ${week.weekNumber} step carries an Arabic-Indic digit');
      }
    }
  });

  test('the Arabic carries its meaning, not just its letters', () {
    // Three defects read off rendered frames, none of which any test could see:
    // a missed period translated as a missed appointment, a verb without its
    // hamza beside one with it, and the word for a documentary film used for a
    // log entry. They are pinned here so they cannot come back.
    final all = <String>[
      for (final week in spec.weeks) ...[
        week.titleAr,
        for (final step in week.steps) step.titleAr,
      ],
      for (final section in spec.sections) ...[
        section.titleAr,
        for (final item in section.items) ...[item.titleAr, item.bodyAr],
      ],
      for (final entry in uiStrings.entries) entry.value['ar'] ?? '',
    ].join('\n');
    const wrong = <String, String>{
      'أول موعد فائت': 'a missed period rendered as a missed appointment',
      'اجري اختبار': 'a verb missing its hamza, next to one that has it',
      'تسجيلية': 'the word for a documentary film used for a log entry',
    };
    for (final entry in wrong.entries) {
      expect(all.contains(entry.key), isFalse,
          reason: '${entry.value}: ${entry.key}');
    }
    // The week 4 step was rewritten to the NHS wording (a home test from about
    // three and a half weeks, 99% accurate), so the control follows the content:
    // the Arabic still has to say the words for a pregnancy test.
    expect(all, contains('اختبار الحمل'));
    expect(all, contains('أول دورة فائتة'));
    expect(all, contains('أضيفي تسجيلاً'));
  });

  test('a source date is a date, and never a date without the page', () {
    // The field exists so a page can carry the day it was last read. Nothing
    // is filled in yet: every source in the app is undated, which is the
    // truthful state of a citation nobody has re-checked. What this test
    // stops is a date typed in without the page having been opened - the
    // shape of that mistake is a plausible-looking day next to a URL nobody
    // read, and it is worse than a blank because it claims work was done.
    final sources = <Source>[...spec.sources];
    for (final section in spec.sections) {
      for (final item in section.items) {
        if (item.source != null) sources.add(item.source!);
      }
    }
    for (final f in spec.foods) {
      sources.addAll(f.sources);
    }
    for (final s in sources) {
      expect(s.url, startsWith('http'), reason: 'a dated page needs a URL');
      for (final d in [s.checkedEn, s.checkedAr]) {
        if (d.isEmpty) continue;
        expect(RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(d), isTrue,
            reason: '$d on ${s.url} is not a date');
      }
      expect(s.checkedEn.isEmpty, s.checkedAr.isEmpty,
          reason: 'a source read in one language was read');
    }
  });
}
