// The hero's copy, built the way the home page builds it.
//
// The harnesses used to pass their own words, and a frame then showed حركة
// الجنين on the kick tile while the app's table said الرفسات - an artifact that
// did not match the artifact that ships. So this reads the app's own strings,
// with the same placeholders, the same date formatting and the same title
// stripping the page uses. If a word changes in strings.dart, every frame
// changes with it, which is the point.
import 'package:pregnancytrackerdaybydaycalculator/core/art/home_hero.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/l10n/digits.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/l10n/strings.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';

/// The week's title without the "23: " prefix the spec carries.
///
/// The same rule the page applies: the numeral is already on the screen, and a
/// label that repeats it reads as a heading rather than as a sentence.
String heroTitle(String title) {
  final i = title.indexOf(':');
  if (i < 0 || i > 24) return title;
  return title.substring(i + 1).trim();
}

HomeHeroCopy heroCopy(String lang, int weekIndex) {
  final week = spec.weeks[weekIndex];
  return HomeHeroCopy(
    weekLabel: (n, from) => t('home_week_label', lang)
        .replaceAll('{week}', lat(n))
        .replaceAll('{from}', readableDate(from, lang)),
    artLabel: (n, title) => t('home_art_label', lang)
        .replaceAll('{week}', lat(n))
        .replaceAll('{title}', title),
    title: heroTitle(week.title(lang)),
    sentence: t('home_hero_sentence', lang),
    logToday: t('home_log_today', lang),
    kicks: t('home_kicks', lang),
    appointments: t('home_appointments', lang),
    allTools: t('home_all_tools', lang),
    callLine: t('home_call_line', lang),
  );
}
