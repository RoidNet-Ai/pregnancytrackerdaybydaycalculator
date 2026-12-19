import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/l10n/strings.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';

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

  test('the food list carries a source and a date for every row', () {
    if (spec.foods.isEmpty) return;
    // This is a safety list, so the contract is provenance rather than a count:
    // every row names a body it came from, and the page says when it was last
    // read against them.
    expect(spec.foodsReviewedOn, isNotNull,
        reason: 'the food page has no reviewed-on date to show');
    expect(spec.foodsReviewedOn!.isAfter(DateTime.now()), isFalse,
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

  test('the programme is a real multi-week plan when present', () {
    if (spec.weeks.isEmpty) return;
    expect(spec.weeks.length, greaterThanOrEqualTo(8));
    for (final week in spec.weeks) {
      expect(week.steps.length, greaterThanOrEqualTo(3));
      for (final step in week.steps) {
        expect(step.titleEn.trim(), isNotEmpty);
        expect(step.titleAr.trim(), isNotEmpty);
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
    expect(all, contains('أجري اختبار الحمل'));
    expect(all, contains('أول دورة فائتة'));
    expect(all, contains('أضيفي تسجيلاً'));
  });
}
