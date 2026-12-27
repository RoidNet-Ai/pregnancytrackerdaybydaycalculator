import 'threeam_content.dart';
import 'threeam_model.dart';

/// Finding one question by word, at three in the morning.
///
/// She does not have to know the clinical name. The search reads the question
/// in her words, the other names for the same thing, and the first answer, and
/// it is written for the way Arabic is actually typed: without the short
/// vowels, with a plain alef for a hamza, with a ta marbuta or a ha at the end
/// of a word. A search that only matched the exact spelling would fail on the
/// first word she typed.
///
/// An empty result is not a dead end. The index shows a line that says so and
/// gives her the thing that always works: the number.

const _tashkeel = '\u064B\u064C\u064D\u064E\u064F\u0650\u0651\u0652\u0653\u0654\u0655\u0670';
const _tatweel = '\u0640';

/// The text as it is compared: no short vowels, no tatweel, one alef, one ya,
/// one ta marbuta, lower case, single spaces.
String threeAmNormalize(String raw) {
  final buffer = StringBuffer();
  for (final rune in raw.runes) {
    final ch = String.fromCharCode(rune);
    if (_tashkeel.contains(ch) || ch == _tatweel) continue;
    switch (ch) {
      case 'أ':
      case 'إ':
      case 'آ':
      case 'ٱ':
        buffer.write('ا');
      case 'ى':
        buffer.write('ي');
      case 'ة':
        buffer.write('ه');
      case 'ؤ':
        buffer.write('و');
      case 'ئ':
        buffer.write('ي');
      default:
        buffer.write(ch.toLowerCase());
    }
  }
  // Anything that is not a letter, a digit or a space becomes a space, so a
  // question typed with a comma still matches the same question without one.
  final cleaned = buffer.toString().replaceAll(RegExp(r'[^\p{L}\p{N} ]+', unicode: true), ' ');
  return cleaned.replaceAll(RegExp(r'\s+'), ' ').trim();
}

/// The words a query is made of, after normalisation. A query of only spaces
/// has none, and the caller treats that as "no filter" rather than "nothing".
List<String> threeAmQueryWords(String query) {
  final normal = threeAmNormalize(query);
  if (normal.isEmpty) return const [];
  return normal.split(' ');
}

/// Everything about one entry that a word can match, in this language.
String _haystack(ThreeAmEntry entry, String lang) => threeAmNormalize([
      entry.question(lang),
      entry.keywordsEn.join(' '),
      entry.keywordsAr.join(' '),
      entry.usually(lang).join(' '),
      entry.tonight(lang).join(' '),
      entry.call(lang).join(' '),
    ].join(' '));

/// The entries that match [query], in the list's own order.
///
/// Every word of the query must appear somewhere in the entry, which is what
/// makes two words narrow rather than widen the result. An empty query returns
/// everything, because the index's unfiltered state is the whole list.
List<ThreeAmEntry> threeAmSearch(String query, String lang) {
  final words = threeAmQueryWords(query);
  if (words.isEmpty) return threeAmEntries;
  return threeAmEntries.where((entry) {
    final hay = _haystack(entry, lang);
    for (final word in words) {
      if (!hay.contains(word)) return false;
    }
    return true;
  }).toList();
}
