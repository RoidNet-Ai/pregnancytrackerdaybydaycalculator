import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/region/country.dart';

void main() {
  test('the UK keeps every word and number it has today', () {
    // The 338 content sentences were written for England and are right there.
    // Setting the country to the UK must change nothing a reader sees.
    expect(emergencyNumber('GB'), '999');
    expect(careRoute('en', 'GB'), 'your maternity unit or midwife');
    expect(healthLine('en', 'GB'), 'NHS 111');
    expect(numbersNotice('en', 'GB'), isNull);
    expect(numbersNotice('ar', 'GB'), isNull);
  });

  test('a country with a checked number gets that number', () {
    expect(emergencyNumber('TR'), '112');
    expect(emergencyNumber('IE'), '112');
  });

  test('a European country nobody checked still gets 112', () {
    // Poland is not in the app's list of named countries, and 112 is the
    // European emergency number, so she is not left without one.
    expect(countryFor('PL'), isNull);
    expect(emergencyNumber('PL'), '112');
    expect(emergencyNumber('se'), '112');
  });

  test('a country outside Europe gets no number rather than a guess', () {
    // The rule that matters: a wrong number is worse than no number, because a
    // woman with a wrong number believes she has called for help.
    expect(emergencyNumber('EG'), isNull);
    expect(emergencyNumber('SA'), isNull);
    expect(emergencyNumber('US'), isNull);
    final notice = numbersNotice('en', 'EG');
    expect(notice, isNotNull);
    expect(notice, contains('local emergency number'));
    expect(notice, isNot(contains('999')));
    expect(notice, isNot(contains('112')));
  });

  test('the words for her care stop naming a midwife outside the UK', () {
    expect(careRoute('en', 'TR'), 'the hospital or clinic where you will give birth');
    expect(careRoute('ar', 'TR'), 'المستشفى أو العيادة التي ستلدين فيها');
    expect(careRoute('en', 'TR'), isNot(contains('midwife')));
    expect(healthLine('en', 'TR'), 'your local health line');
    expect(healthLine('en', 'TR'), isNot(contains('111')));
  });

  test('every number in the table is a number a phone can dial', () {
    for (final c in kCountries) {
      if (c.emergency == null) continue;
      expect(RegExp(r'^\d{3,4}$').hasMatch(c.emergency!), isTrue,
          reason: '${c.code} has "${c.emergency}"');
    }
  });

  test('every named country answers with a number or with the notice', () {
    // A named country may have no verified number - Egypt and the Gulf states
    // do not, and the app does not invent one. What it must never do is leave
    // her with neither: no number and no sentence telling her the numbers here
    // are the UK's.
    for (final c in kCountries) {
      final number = emergencyNumber(c.code);
      final notice = numbersNotice('en', c.code);
      expect(number != null || notice != null, isTrue,
          reason: '${c.code} has no number and no notice');
      if (c.code == kFallbackCountry) {
        expect(number, '999');
        expect(notice, isNull);
      }
    }
  });

  test('the device region decides, not the language', () {
    // A phone set to Arabic in Turkey reports ar_TR. Taking the language alone
    // would put her in the wrong country, which is the whole reason this reads
    // the region.
    expect(countryFromLocale(const Locale('ar', 'TR')), 'TR');
    expect(countryFromLocale(const Locale('en', 'GB')), 'GB');
    expect(countryFromLocale(const Locale('ar')), kFallbackCountry);
    expect(countryFromLocale(const Locale('ar', 'ZZ')), kFallbackCountry);
  });
}
