import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/signature/gestation.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/threeam/threeam_content.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/threeam/threeam_entry_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/threeam/threeam_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/threeam/threeam_widgets.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/art/motion.dart';

/// The screens, in both languages, at the width of the smallest phone the app
/// still supports. A health screen that overflows or that shows a key instead of
/// a sentence is not a small defect at 3am, so both are tested rather than
/// looked at once.
Future<AppState> _state(String locale, {DateTime? birthDate}) async {
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'locale': locale,
    'flags': '{}',
    'steps': <String>[],
    'entries': '[]',
  });
  final state = AppState();
  await state.load();
  if (birthDate != null) await state.setDateFlag(kBirthDateKey, birthDate);
  return state;
}

Widget _app(AppState state, Widget home) => MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(spec, lang: state.locale.languageCode),
      locale: state.locale,
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      builder: (context, child) => Directionality(
        textDirection: state.locale.languageCode == 'ar'
            ? TextDirection.rtl
            : TextDirection.ltr,
        child: child ?? const SizedBox.shrink(),
      ),
      home: home,
    );

void main() {
  // The night drawing on this page moves. A repeating animation and
  // pumpAndSettle cannot both be right, so the harness holds the settled pose
  // and the motion is asserted against the painter instead.
  setUp(() => artMotionPausedForTests = true);

  testWidgets('the index carries the number, the list and the caveat',
      (tester) async {
    final state = await _state('en');
    await tester.pumpWidget(_app(state, ThreeAmPage(state: state)));
    await tester.pumpAndSettle();

    expect(find.text('The 3am answer'), findsOneWidget);
    // The number is on the screen before anything is tapped.
    expect(find.textContaining('999'), findsWidgets);
    expect(find.textContaining('111'), findsWidgets);
    expect(find.text('This is a list of questions, not a diagnosis.'),
        findsOneWidget);
    // The first question of the half she is in, and its heading.
    expect(find.text('If you are pregnant'), findsOneWidget);
    expect(find.text('There is blood when I wipe.'), findsOneWidget);
    // A key would render as its own name; none may reach the screen.
    expect(find.text('block_usually'), findsNothing);
  });

  testWidgets('the Arabic index is right to left and carries its own words',
      (tester) async {
    final state = await _state('ar');
    await tester.pumpWidget(_app(state, ThreeAmPage(state: state)));
    await tester.pumpAndSettle();

    expect(find.text('جواب الثالثة فجراً'), findsOneWidget);
    expect(find.text('إن كنت حاملاً'), findsOneWidget);
    expect(find.text('نزل دم وأنا أمسح.'), findsOneWidget);
    expect(find.textContaining('999'), findsWidgets);
    final direction = tester.widget<Directionality>(
      find.byType(Directionality).first,
    );
    expect(direction.textDirection, TextDirection.rtl);
  });

  testWidgets('with a birth date entered, the after-birth questions come first',
      (tester) async {
    final state = await _state('en',
        birthDate: DateTime.now().subtract(const Duration(days: 10)));
    tester.view.physicalSize = const Size(390 * 2, 3000 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);
    expect(state.dateFlag(kBirthDateKey), isNotNull,
        reason: 'the birth date did not reach the state');
    await tester.pumpWidget(_app(state, ThreeAmPage(state: state)));
    await tester.pumpAndSettle();

    final after = tester.getTopLeft(find.text('In the weeks after the birth'));
    final pregnant = tester.getTopLeft(find.text('If you are pregnant'));
    expect(after.dy, lessThan(pregnant.dy),
        reason: 'the half she is in belongs above the other');
    expect(find.text('Your baby is here, so these come first.'), findsOneWidget);
  });

  testWidgets('search narrows the list, and a miss gives her the number back',
      (tester) async {
    final state = await _state('en');
    await tester.pumpWidget(_app(state, ThreeAmPage(state: state)));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'headache');
    await tester.pumpAndSettle();
    expect(find.text('A headache that will not go away.'), findsOneWidget);
    expect(find.text('There is blood when I wipe.'), findsNothing);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();
    expect(find.text('No question matches that word.'), findsOneWidget);
    // The reassurance sits below the drawing now, so it is below the fold on a
    // short screen. The emergency strip is pinned above the list and never
    // scrolls, so the number itself is on screen either way; this scrolls to
    // the sentence rather than asserting it was above the fold.
    await tester.scrollUntilVisible(
      find.textContaining('call your midwife or maternity unit'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(
      find.textContaining('call your midwife or maternity unit'),
      findsWidgets,
    );
  });

  testWidgets('a question opens its page, with the three answers in order',
      (tester) async {
    final state = await _state('en');
    // Tall enough that all four blocks are mounted at once: the test compares
    // their order on the page, which needs them all in the tree.
    tester.view.physicalSize = const Size(390 * 2, 1800 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_app(state, ThreeAmPage(state: state)));
    await tester.pumpAndSettle();

    await tester.tap(find.text('There is blood when I wipe.'));
    await tester.pumpAndSettle();
    expect(find.byType(ThreeAmEntryPage), findsOneWidget);

    // The order is the promise: what it is, then tonight, then the call.
    final usually = tester.getTopLeft(find.textContaining('What it usually is'));
    final tonight = tester.getTopLeft(find.textContaining('What to do tonight'));
    final call = tester.getTopLeft(find.textContaining('When to call'));
    expect(usually.dy, lessThan(tonight.dy));
    expect(tonight.dy, lessThan(call.dy));
    // This entry's card states a softer level than the entry does, so the card
    // is not printed here at all: one answer, and nothing about the app's own
    // cards. Its wording stays untouched everywhere it stands on its own.
    expect(find.text('Bleeding from the vagina'), findsNothing);
    expect(find.text('Call your midwife or maternity unit today, whatever the amount.'),
        findsNothing);
    expect(find.textContaining('one step softer'), findsNothing);
    expect(find.textContaining('the answer here'), findsNothing);
    // The level itself is said once, inside the block.
    expect(
        find.text('Call your midwife, your GP or your maternity unit now'),
        findsOneWidget);
    expect(find.text('When to call'), findsOneWidget);
    // And the page says where it came from and when it was read. The source
    // line is at the foot of the page, so the test scrolls to it rather than
    // assuming a phone tall enough to show everything at once.
    await tester.scrollUntilVisible(
      find.textContaining('Tommy'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.textContaining('Tommy'), findsWidgets);
    expect(find.textContaining('27 Dec 2026'), findsOneWidget);
    expect(find.textContaining('999'), findsWidgets);
  });

  testWidgets('a card that agrees with the entry is printed in full',
      (tester) async {
    final state = await _state('en');
    final entry = threeAmEntryById('headache')!;
    tester.view.physicalSize = const Size(390 * 2, 1800 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(state, ThreeAmEntryPage(state: state, entry: entry)),
    );
    await tester.pumpAndSettle();
    expect(entry.cardLevel, entry.level);
    expect(
      find.text('These can be pre-eclampsia. Call your maternity unit, and they '
          'will check your blood pressure and urine. If you cannot reach them, '
          'call 111.'),
      findsOneWidget,
    );
    expect(find.textContaining('one step softer'), findsNothing);
  });

  testWidgets('the emergency level is the one that carries the mark',
      (tester) async {
    final state = await _state('en');
    final entry = threeAmEntryById('bleeding-after')!;
    tester.view.physicalSize = const Size(390 * 2, 1400 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(state, ThreeAmEntryPage(state: state, entry: entry)),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Call an ambulance now'), findsOneWidget);
    final block = tester.widget<ThreeAmCallBlock>(find.byType(ThreeAmCallBlock));
    expect(block.entry.level.name, 'emergency');
    expect(block.flag, isNull, reason: 'no danger card covers this ground');
  });

  testWidgets('nothing overflows at the smallest width, in either language',
      (tester) async {
    for (final locale in ['en', 'ar']) {
      final state = await _state(locale);
      for (final id in [
        'bleeding',
        'movements',
        'headache',
        'bleeding-after',
        'mind-after',
        'fall',
      ]) {
        final entry = threeAmEntryById(id)!;
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          _app(state, ThreeAmEntryPage(state: state, entry: entry)),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull,
            reason: '$id overflows in $locale');
        // The number survives the narrowest phone too.
        expect(find.byType(ThreeAmEmergencyStrip), findsOneWidget);
      }
      tester.view.reset();
      await tester.pumpWidget(_app(state, ThreeAmPage(state: state)));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'index overflows $locale');
    }
  });

  testWidgets('the route builder answers for its own names and nothing else',
      (tester) async {
    final state = await _state('en');
    expect(threeAmRoute, '/threeam');
    expect(threeAmEntryRoute('bleeding'), '/threeam/bleeding');
    expect(
      threeAmRouteFor(const RouteSettings(name: threeAmRoute), state),
      isA<MaterialPageRoute<void>>(),
    );
    expect(
      threeAmRouteFor(
          const RouteSettings(name: '/threeam/bleeding-after'), state),
      isA<MaterialPageRoute<void>>(),
    );
    // An unknown id is not a page: the framework keeps its own handling rather
    // than showing a blank screen.
    expect(
      threeAmRouteFor(const RouteSettings(name: '/threeam/nope'), state),
      isNull,
    );
    expect(
      threeAmRouteFor(const RouteSettings(name: '/calculators'), state),
      isNull,
    );
    expect(threeAmRouteFor(const RouteSettings(), state), isNull);
  });
}
