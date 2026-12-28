import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/region/country.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/pp_danger_page.dart';

/// The three in the morning page, and the one sentence on it that has to change
/// with the country.
///
/// The page used to end with "The numbers above are England's. If you are
/// elsewhere, use your own emergency number and your own maternity unit." That
/// sentence was the only place in the app that admitted there is an elsewhere,
/// and it made the reader supply the number herself. Now the page asks the
/// country table: nothing for the UK, and for everyone else her own number, or
/// the neutral sentence when the table has not been checked for her country.
Future<AppState> _state(String country) async {
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'locale': 'en',
    'flags': '{}',
    'steps': <String>[],
    'entries': '[]',
  });
  final state = AppState();
  await state.load();
  await state.setCountry(country);
  return state;
}

Widget _app(AppState state) => MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(spec, lang: 'en'),
      home: PpDangerPage(state: state),
    );

void main() {
  testWidgets('in the UK the page says nothing about other countries',
      (tester) async {
    final state = await _state('GB');
    await tester.pumpWidget(_app(state));
    await tester.pumpAndSettle();

    // The old sentence is gone rather than sitting under a number that is now
    // right for her, and no country notice is printed because there is nothing
    // to correct.
    expect(find.textContaining("England's"), findsNothing);
    expect(find.textContaining('Your emergency number is'), findsNothing);
  });

  testWidgets('in Turkey the page names 112 and not England', (tester) async {
    final state = await _state('TR');
    await tester.pumpWidget(_app(state));
    await tester.pumpAndSettle();

    expect(find.textContaining("England's"), findsNothing);
    expect(find.textContaining('Your emergency number is 112'), findsOneWidget);
  });

  testWidgets('a country nobody checked gets the neutral sentence, no digits',
      (tester) async {
    // Saudi Arabia is named in the app and has no checked number, and it is
    // outside Europe, so 112 is not claimed for it either.
    final state = await _state('SA');
    await tester.pumpWidget(_app(state));
    await tester.pumpAndSettle();

    expect(find.textContaining('Your emergency number is'), findsNothing);
    expect(find.textContaining('Use your local emergency number'), findsOneWidget);
    expect(emergencyNumber('SA'), isNull);
  });
}
