// The country decides what the danger page says, not only what the 3am strip says.
//
// country_test.dart proves the lookup: GB is 999, TR is 112, EG has no checked
// number at all. That is the function. This is the page - the card body a woman
// reads at three in the morning - rendered three times with three countries, so
// that "the lookup exists" and "the card she reads uses it" stop being the same
// claim. A page that ignored the lookup would pass every test in that file.
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/pp_danger_page.dart';

Future<AppState> _stateFor(String code) async {
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'locale': 'en',
    'country': code,
  });
  final state = AppState();
  await state.load();
  return state;
}

Widget _app(AppState state) => MaterialApp(
      theme: buildTheme(spec, lang: 'en'),
      locale: const Locale('en'),
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: PpDangerPage(state: state),
    );

void main() {
  // The notice's own opening, which only the non-UK sentence carries. Asserting
  // on that rather than on "emergency number" keeps the test about the notice
  // and not about whatever a card body happens to say.
  const noticeOpening = 'written for the NHS';

  testWidgets('the danger page says what the country says', (tester) async {
    await tester.pumpWidget(_app(await _stateFor('GB')));
    await tester.pump();
    expect(find.textContaining(noticeOpening), findsNothing,
        reason: 'a reader in the UK gets no notice: her numbers are the page');

    await tester.pumpWidget(_app(await _stateFor('TR')));
    await tester.pump();
    expect(find.textContaining(noticeOpening), findsOneWidget);
    expect(find.textContaining('Your emergency number is 112'), findsOneWidget,
        reason: 'Turkey is checked against the interior ministry page');

    await tester.pumpWidget(_app(await _stateFor('EG')));
    await tester.pump();
    expect(find.textContaining(noticeOpening), findsOneWidget);
    expect(find.textContaining('112'), findsNothing,
        reason: 'Egypt has no checked number, and a guess is worse than none');
    expect(find.textContaining('999'), findsNothing);
  });
}
