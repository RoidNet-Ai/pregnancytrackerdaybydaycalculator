// The appointment checklist is content, and content rots in two ways: an id
// gets duplicated so ticking one line ticks another, and a line loses one of its
// two languages so an Arabic screen prints English. Both are cheap to catch.
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/data/checklist.dart';

void main() {
  test('every line has both languages and a unique id', () {
    final ids = <String>{};
    for (final item in prenatalChecklist) {
      expect(item.id.trim(), isNotEmpty);
      expect(ids.add(item.id), isTrue, reason: 'duplicate id ${item.id}');
      expect(item.labelEn.trim(), isNotEmpty, reason: item.id);
      expect(item.labelAr.trim(), isNotEmpty, reason: item.id);
      expect(RegExp(r'[\u0600-\u06FF]').hasMatch(item.labelAr), isTrue,
          reason: '${item.id} Arabic label is not Arabic');
      // A line with a sentence has it in both languages, or the Arabic screen
      // prints English.
      expect(item.bodyAr.isEmpty, item.bodyEn.isEmpty,
          reason: '${item.id} has a body in one language and not the other');
    }
  });

  test('no Arabic line carries a Latin word', () {
    // The rule is the owner's: an Arabic screen carries no Latin characters for
    // an institution, a source, or anything that has a natural Arabic name.
    // NICE, Anti-D and group B strep all fall to that and all three are Arabic.
    //
    // A printed form code is the one exception, because she has to match it to
    // the paper in her hand and a transliteration would break the only thing the
    // name is for. It is allowed by shape and by proof rather than by being
    // written down: two to four capitals, an optional space, one or two digits,
    // and the same code printed in the English of the same line. A stray "B12"
    // fails the first condition's proof, and a new acronym fails the shape.
    final formCode = RegExp(r'[A-Z]{2,4} ?\d{1,2}');
    for (final item in prenatalChecklist) {
      for (final (ar, en) in [
        (item.labelAr, item.labelEn),
        (item.bodyAr, item.bodyEn),
      ]) {
        final stripped = ar.replaceAll(formCode, '');
        expect(RegExp(r'[A-Za-z]').hasMatch(stripped), isFalse,
            reason: '${item.id} carries Latin letters in Arabic: $ar');
        for (final code in formCode.allMatches(ar)) {
          expect(en.contains(code.group(0)!), isTrue,
              reason: '${item.id} names ${code.group(0)} in Arabic and not in '
                  'English, so the reader cannot match it to the paper');
        }
      }
    }
  });

  test('the three trimesters hold the list the page shows', () {
    // The counts follow the corrected list: four in the first trimester, ten
    // in the second (the appointments the old list folded into "every two
    // weeks" are now their own lines, and the RSV vaccine joined them at 28
    // weeks), seven in the third. A line moving
    // between trimesters should fail here rather than quietly leave a section
    // short.
    expect(checkItemsFor(Trimester.first).length, 4);
    expect(checkItemsFor(Trimester.second).length, 10);
    expect(checkItemsFor(Trimester.third).length, 7);
    expect(prenatalChecklist.length, 21);
    expect(
      checkItemsFor(Trimester.first).length +
          checkItemsFor(Trimester.second).length +
          checkItemsFor(Trimester.third).length,
      prenatalChecklist.length,
    );
  });
}
