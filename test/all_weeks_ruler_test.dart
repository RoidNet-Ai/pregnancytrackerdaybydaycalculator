// The ruler gets the pregnancy scale, and her real week on it.
//
// The defect this exists for: the call site clamped her week to
// spec.weeks.last.weekNumber, and spec.weeks holds 54 entries - 42 pregnancy
// weeks and then 12 after-birth weeks - so the clamp was 12. Every week from 13
// to 42 was drawn as week 12, and a woman at 30 saw the pin on 12. The same
// mistake handed the ruler 54 marks, so the postnatal tail was drawn as a pale
// "not written yet" run past the 42 anchor.
//
// It asserts the call site rather than the painting, because the call site is
// where the wrong number was: the widget was given a week it could not know was
// wrong. Three weeks, not one - a single frame at one week is what let this
// through the first time.
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/weeks_ruler.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/signature/gestation.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/week/all_weeks_page.dart';

Future<AppState> _stateAt(int week) async {
  SharedPreferences.setMockInitialValues({'onboarded': true, 'locale': 'en'});
  final state = AppState();
  await state.load();
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  // weeksPregnant is (pregnancyDays - daysLeft) ~/ 7, so this due date lands
  // exactly on `week`.
  await state.setDateFlag(
    kDueDateKey,
    today.add(Duration(days: pregnancyDays - 7 * week)),
  );
  return state;
}

Widget _app(AppState state) => MaterialApp(
      theme: buildTheme(spec, lang: 'en'),
      locale: const Locale('en'),
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: AllWeeksPage(state: state),
    );

void main() {
  testWidgets('the ruler gets the pregnancy weeks, and her own week on them',
      (tester) async {
    for (final week in [6, 21, 30]) {
      await tester.pumpWidget(_app(await _stateAt(week)));
      await tester.pump();
      final ruler = tester.widget<WeeksRuler>(find.byType(WeeksRuler));
      expect(ruler.weeks.length, 42,
          reason: 'spec.weeks carries the after-birth weeks too, so the ruler '
              'must be given the pregnancy scale alone (week $week)');
      expect(ruler.weeks.first, 1);
      expect(ruler.weeks.last, 42);
      expect(ruler.current, week,
          reason: 'a woman at $week must not be drawn as another week');
    }
  });
}
