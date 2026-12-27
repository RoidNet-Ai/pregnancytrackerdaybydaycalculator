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
    }
  });

  test('the three trimesters hold the list the page shows', () {
    // The counts follow the corrected list: four in the first trimester, nine
    // in the second (the appointments the old list folded into "every two
    // weeks" are now their own lines), seven in the third. A line moving
    // between trimesters should fail here rather than quietly leave a section
    // short.
    expect(checkItemsFor(Trimester.first).length, 4);
    expect(checkItemsFor(Trimester.second).length, 9);
    expect(checkItemsFor(Trimester.third).length, 7);
    expect(prenatalChecklist.length, 20);
    expect(
      checkItemsFor(Trimester.first).length +
          checkItemsFor(Trimester.second).length +
          checkItemsFor(Trimester.third).length,
      prenatalChecklist.length,
    );
  });
}
