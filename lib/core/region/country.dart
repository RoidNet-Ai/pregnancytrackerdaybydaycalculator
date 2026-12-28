import 'package:material_ui/material_ui.dart';

/// Where the woman reading this is giving birth, and what that changes.
///
/// The app was written for England, because the sources are English and the
/// care it describes is the NHS. It is sold in Arabic to women in Istanbul,
/// Cairo and Amman, and until now every route to help in it was England's: 999
/// on a red-flag card looks authoritative and does not answer in any of those
/// places.
///
/// So there is one fact - the country - and three things read it: the emergency
/// number, the words for the people who care for her, and the number to ring
/// when it is not an emergency.
///
/// The table is deliberately small. A country whose number has not been checked
/// does not get a guess: inside Europe it gets 112, which is the European
/// emergency number and works across the union, and outside Europe it gets a
/// neutral sentence that names no number at all. A wrong number is worse than
/// no number, because a woman with a wrong number believes she has called for
/// help.
class Country {
  const Country({
    required this.code,
    required this.nameEn,
    required this.nameAr,
    this.emergency,
    this.inEurope = false,
  });

  /// ISO 3166-1 alpha-2.
  final String code;
  final String nameEn;
  final String nameAr;

  /// The number to ring for an ambulance, when it has been checked.
  final String? emergency;

  /// Inside Europe 112 is the fallback, because it is a single number that
  /// reaches the emergency services across the union.
  final bool inEurope;

  String name(String lang) => lang == 'ar' ? nameAr : nameEn;
}

/// The countries the app names. Everything not in this list is "somewhere
/// else", which is a real answer and not a failure: it produces the neutral
/// sentences, which are true everywhere.
///
/// Three numbers here have been checked against a government or EU page, and
/// only three. Verified 28 December 2026:
///   999  GB  NHS, "When to call 999"
///            https://www.nhs.uk/nhs-services/urgent-and-emergency-care-services/when-to-call-999/
///   112  IE  gov.ie, Department of the Taoiseach, "How to contact emergency
///            services in Ireland"
///            https://gov.ie/en/department-of-the-taoiseach/services/how-to-contact-emergency-services-in-ireland/
///   112  TR  T.C. İçişleri Bakanlığı, "Acil Durumda Tek Numara 112"
///            https://icisleri.gov.tr/acil-durumda-tek-numara-112
/// The European fallback below rests on the EU's own page, which says 112 is
/// the number that reaches the emergency services in every EU country and many
/// others in Europe:
///            https://europa.eu/youreurope/citizens/travel/security-and-emergencies/emergency/index_en.htm
/// An entry added without a page behind it is a guess wearing a country's name.
const List<Country> kCountries = [
  // 999, NHS "When to call 999" (see above).
  Country(code: 'GB', nameEn: 'the United Kingdom', nameAr: 'المملكة المتحدة', emergency: '999', inEurope: true),
  // 112, gov.ie (see above).
  Country(code: 'IE', nameEn: 'Ireland', nameAr: 'أيرلندا', emergency: '112', inEurope: true),
  // 112, T.C. İçişleri Bakanlığı (see above).
  Country(code: 'TR', nameEn: 'Turkey', nameAr: 'تركيا', emergency: '112', inEurope: true),
  Country(code: 'FR', nameEn: 'France', nameAr: 'فرنسا', inEurope: true),
  Country(code: 'DE', nameEn: 'Germany', nameAr: 'ألمانيا', inEurope: true),
  Country(code: 'ES', nameEn: 'Spain', nameAr: 'إسبانيا', inEurope: true),
  Country(code: 'IT', nameEn: 'Italy', nameAr: 'إيطاليا', inEurope: true),
  Country(code: 'NL', nameEn: 'the Netherlands', nameAr: 'هولندا', inEurope: true),
  Country(code: 'BE', nameEn: 'Belgium', nameAr: 'بلجيكا', inEurope: true),
  Country(code: 'PT', nameEn: 'Portugal', nameAr: 'البرتغال', inEurope: true),
  Country(code: 'GR', nameEn: 'Greece', nameAr: 'اليونان', inEurope: true),
  Country(code: 'EG', nameEn: 'Egypt', nameAr: 'مصر'),
  Country(code: 'SA', nameEn: 'Saudi Arabia', nameAr: 'السعودية'),
  Country(code: 'AE', nameEn: 'the United Arab Emirates', nameAr: 'الإمارات'),
  Country(code: 'JO', nameEn: 'Jordan', nameAr: 'الأردن'),
  Country(code: 'QA', nameEn: 'Qatar', nameAr: 'قطر'),
];

const String kFallbackCountry = 'GB';

/// The European countries 112 reaches, whether or not the app names them. A
/// country here that is not in [kCountries] still gets 112, because 112 is the
/// European emergency number and works across the union; a country outside this
/// set gets no number at all until somebody has checked one.
const Set<String> kEuropeanCodes = {
  'AL', 'AD', 'AT', 'BA', 'BE', 'BG', 'HR', 'CY', 'CZ', 'DK', 'EE', 'FI',
  'FR', 'DE', 'GR', 'HU', 'IS', 'IE', 'IT', 'XK', 'LV', 'LI', 'LT', 'LU',
  'MT', 'MD', 'MC', 'ME', 'NL', 'MK', 'NO', 'PL', 'PT', 'RO', 'RU', 'SM',
  'RS', 'SK', 'SI', 'ES', 'SE', 'CH', 'TR', 'UA', 'GB', 'VA',
};

Country? countryFor(String? code) {
  if (code == null) return null;
  for (final c in kCountries) {
    if (c.code == code.toUpperCase()) return c;
  }
  return null;
}

/// The emergency number for a country, or null when no number is known.
///
/// Null is not "nothing to say": the caller prints the neutral sentence. What
/// this must never do is return a plausible number for a country nobody has
/// checked.
String? emergencyNumber(String? code) {
  if (code == null) return null;
  final upper = code.toUpperCase();
  final c = countryFor(upper);
  if (c?.emergency != null) return c!.emergency;
  if (kEuropeanCodes.contains(upper)) return '112';
  return null;
}

/// What she calls the people who look after her in pregnancy.
///
/// In the UK that is the maternity unit and the midwife, and those words are
/// exactly right. Elsewhere they are not: in Turkey the care is a family doctor
/// and the hospital, and "your midwife" is a role that may not exist. So the
/// neutral sentence names the place she will give birth rather than a job title.
String careRoute(String lang, String? code) {
  final uk = code == null || code.toUpperCase() == kFallbackCountry;
  if (uk) {
    return lang == 'ar' ? 'وحدة الولادة أو القابلة' : 'your maternity unit or midwife';
  }
  return lang == 'ar'
      ? 'المستشفى أو العيادة التي ستلدين فيها'
      : 'the hospital or clinic where you will give birth';
}

/// The number to ring when it is urgent but not an emergency.
String healthLine(String lang, String? code) {
  final uk = code == null || code.toUpperCase() == kFallbackCountry;
  if (uk) return lang == 'ar' ? 'الرقم 111' : 'NHS 111';
  return lang == 'ar' ? 'خط الصحة المحلي' : 'your local health line';
}

/// The sentence that goes at the top of anything with a number in it.
///
/// The postpartum danger page has carried a version of this for a while and it
/// was the only place in the app that admitted there is an elsewhere. It says
/// the same thing here, in one sentence, for every country that is not the UK.
String? numbersNotice(String lang, String? code) {
  final uk = code == null || code.toUpperCase() == kFallbackCountry;
  if (uk) return null;
  final number = emergencyNumber(code);
  if (lang == 'ar') {
    return number == null
        ? 'الأرقام والنصائح هنا مكتوبة للصحة البريطانية. استخدمي رقم الطوارئ المحلي في بلدك، والمستشفى الذي ستلدين فيه.'
        : 'النصائح هنا مكتوبة للصحة البريطانية. رقم الطوارئ في بلدك هو $number، واطلبي المساعدة من المستشفى الذي ستلدين فيه.';
  }
  return number == null
      ? 'The advice here is written for the NHS in the UK. Use your local emergency number, and the hospital where you will give birth.'
      : 'The advice here is written for the NHS in the UK. Your emergency number is $number, and your care is at the hospital where you will give birth.';
}

/// The country a device suggests, from its locale. The region part of a locale
/// is the honest signal: a phone set to Arabic in Turkey reports ar_TR, and the
/// language alone would put her in the wrong country.
String countryFromLocale(Locale locale) {
  final region = locale.countryCode?.toUpperCase();
  if (region != null && region.isNotEmpty && countryFor(region) != null) {
    return region;
  }
  return kFallbackCountry;
}
