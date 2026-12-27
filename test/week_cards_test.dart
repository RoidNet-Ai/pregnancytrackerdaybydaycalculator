// The encyclopedia's rules, tested rather than trusted.
//
// A card that cannot name its source is a claim this app cannot keep, and a
// card that makes two points is the thing the owner named as the fault. Both
// are cheap to check here and impossible to check by reading 38 cards.

import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/spec.dart';

void main() {
  final week21 = spec.weeks.firstWhere(
    (w) => w.phase == WeekPhase.pregnancy && w.weekNumber == 21,
  );

  test('week 21 has cards, and they cover every group', () {
    expect(week21.cards, isNotEmpty);
    for (final group in CardGroup.values) {
      expect(
        week21.cards.where((c) => c.group == group),
        isNotEmpty,
        reason: 'no card in $group',
      );
    }
  });

  test('every card is written in both languages', () {
    for (final card in week21.cards) {
      expect(card.titleEn.trim(), isNotEmpty);
      expect(card.titleAr.trim(), isNotEmpty);
      expect(card.bodyEn.trim(), isNotEmpty);
      expect(card.bodyAr.trim(), isNotEmpty);
      // A card whose Arabic is the English sentence is not written Arabic.
      expect(card.titleAr, isNot(card.titleEn));
      expect(card.bodyAr, isNot(card.bodyEn));
    }
  });

  test('every card names its source and the day it was checked', () {
    for (final card in week21.cards) {
      expect(card.source.label.trim(), isNotEmpty);
      expect(card.source.url, startsWith('https://'));
      expect(card.source.labelAr.trim(), isNotEmpty);
      expect(card.checkedEn.trim(), isNotEmpty);
      expect(card.checkedAr.trim(), isNotEmpty);
    }
  });

  test('a card makes one point: it is a card, not a chapter', () {
    // The owner's test, applied as a number so it cannot drift: a card that
    // runs past this is two ideas sharing a heading, and the fix is to split
    // it rather than to shorten it.
    for (final card in week21.cards) {
      final words = card.bodyEn.split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
      expect(words.length, lessThanOrEqualTo(55),
          reason: 'too long to be one idea: ${card.titleEn}');
      // One paragraph. A blank line inside a card is a second card.
      expect(card.bodyEn.contains('\n'), isFalse,
          reason: 'paragraph break inside: ${card.titleEn}');
    }
  });

  test('the sources are the ones the app is allowed to cite', () {
    for (final card in week21.cards) {
      expect(card.source.url, contains('nhs.uk'),
          reason: 'unsourced body: ${card.titleEn}');
    }
  });
}
