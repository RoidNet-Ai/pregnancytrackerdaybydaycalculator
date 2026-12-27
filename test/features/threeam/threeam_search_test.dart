import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/threeam/threeam_content.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/threeam/threeam_search.dart';

/// Search is the second way in, and at 3am it is used by someone typing badly:
/// without the short vowels, with a plain alef for a hamza, on a keyboard that
/// offers a ta marbuta where the word ends in a ha. It has to work anyway.
void main() {
  test('normalisation removes what Arabic keyboards add and keeps the word',
      () {
    // Tashkeel, tatweel, the three alefs, the alef maqsura, the ta marbuta.
    expect(threeAmNormalize('نَزِيف'), 'نزيف');
    expect(threeAmNormalize('نَزِيـــف'), 'نزيف');
    expect(threeAmNormalize('إفرازات'), 'افرازات');
    expect(threeAmNormalize('ألم'), 'الم');
    expect(threeAmNormalize('آلام'), 'الام');
    expect(threeAmNormalize('حكة'), 'حكه');
    expect(threeAmNormalize('مستشفى'), 'مستشفي');
    // Case and punctuation are not part of a word.
    expect(threeAmNormalize('  Bleeding,  NOW! '), 'bleeding now');
  });

  test('an empty query is the whole list, not nothing', () {
    expect(threeAmSearch('', 'en').length, threeAmEntries.length);
    expect(threeAmSearch('   ', 'en').length, threeAmEntries.length);
    expect(threeAmQueryWords('   '), isEmpty);
  });

  test('a word finds its question in English', () {
    final bleeding = threeAmSearch('bleeding', 'en').map((e) => e.id);
    expect(bleeding, contains('bleeding'));
    final headache = threeAmSearch('headache', 'en').map((e) => e.id);
    expect(headache, contains('headache'));
    final movements = threeAmSearch('movements', 'en').map((e) => e.id);
    expect(movements, contains('movements'));
  });

  test('a word finds its question in Arabic, with or without the hamza', () {
    for (final query in ['نزيف', 'نَزيف']) {
      final ids = threeAmSearch(query, 'ar').map((e) => e.id);
      expect(ids, contains('bleeding'), reason: 'query "$query"');
    }
    // A plain alef typed where the content has a hamza.
    expect(threeAmSearch('الم في بطني', 'ar').map((e) => e.id),
        contains('stomach-pain'));
    // A ha typed where the word ends in a ta marbuta.
    expect(threeAmSearch('حكه', 'ar').map((e) => e.id), contains('itching'));
  });

  test('two words narrow the result rather than widening it', () {
    final one = threeAmSearch('pain', 'en');
    final two = threeAmSearch('pain tummy', 'en');
    expect(two.length, lessThanOrEqualTo(one.length));
    expect(two.map((e) => e.id), contains('stomach-pain'));
  });

  test('a word that matches nothing returns nothing, and the screen says so',
      () {
    expect(threeAmSearch('zzz', 'en'), isEmpty);
    expect(threeAmSearch('كسكس', 'ar'), isEmpty);
  });

  test('search keeps the list order rather than ranking by relevance', () {
    // The order is the reading order of the list, and a search that reshuffled
    // it would put a question about a leg above the one about bleeding.
    final ids = threeAmSearch('call', 'en').map((e) => e.id).toList();
    final positions = [
      for (final id in ids) threeAmEntries.indexWhere((e) => e.id == id),
    ];
    final sorted = [...positions]..sort();
    expect(positions, sorted);
  });
}
