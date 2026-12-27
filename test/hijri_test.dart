// The Umm al-Qura conversion is the one place in this app where a wrong number
// is invisible: a date one day out looks like a date. So the checks below are
// pairs read from outside this repo, not values this code produced.
//
// Each Gregorian date and its Hijri day were read from a public Umm al-Qura
// converter (aladhan.com, method HJCoSA) on 26 December 2026, before the code
// they check was written here. If a later change to the table or the arithmetic
// moves any of them, this fails.
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/calendar/hijri.dart';

void main() {
  test('the conversion matches Umm al-Qura on days checked outside this repo',
      () {
    const cases = <String, List<int>>{
      '2026-12-26': [1448, 7, 17],
      '2026-01-01': [1447, 7, 12],
      '2027-06-15': [1449, 1, 10],
      '2025-03-01': [1446, 9, 1],
      '2026-08-14': [1448, 3, 1],
    };
    for (final entry in cases.entries) {
      final parts = entry.key.split('-').map(int.parse).toList();
      final h = hijriFromGregorian(DateTime(parts[0], parts[1], parts[2]));
      expect(h, isNotNull, reason: entry.key);
      expect([h!.year, h.month, h.day], entry.value, reason: entry.key);
    }
  });

  test('the label reads the same way in both languages', () {
    final date = DateTime(2026, 12, 26);
    expect(hijriLabel(date, 'en'), '17 Rajab 1448');
    expect(hijriLabel(date, 'ar'), '17 رجب 1448');
    // Latin digits everywhere: the owner rule applies to this date like every
    // other number in the app, so an Arabic-Indic digit here is a defect.
    expect(hijriLabel(date, 'ar').contains('\u0661'), isFalse);
  });

  test('outside the table there is no date rather than a wrong one', () {
    // The table starts in 1356 AH. Before it, the app says nothing rather than
    // extrapolating a month length that nobody published.
    expect(hijriFromGregorian(DateTime(1900, 1, 1)), isNull);
    expect(hijriLabel(DateTime(1900, 1, 1), 'en'), isEmpty);
  });

  test('every month has a name in both languages', () {
    for (var month = 1; month <= 12; month++) {
      expect(hijriMonthName(month, 'en').trim(), isNotEmpty);
      expect(RegExp(r'[\u0600-\u06FF]').hasMatch(hijriMonthName(month, 'ar')),
          isTrue,
          reason: 'month $month has no Arabic name');
    }
  });
}
