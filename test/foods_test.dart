import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/foods/foods_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/art/motion.dart';

/// The food list is a safety page, so what is checked is provenance and the
/// date on the page, not that the rows exist.
void main() {
  // Every drawing in the app holds its settled pose in tests: a repeating
  // animation and pumpAndSettle cannot both be right.
  setUp(() => artMotionPausedForTests = true);

  Future<AppState> appState(String lang) async {
    SharedPreferences.setMockInitialValues({
      'onboarded': true,
      'locale': lang,
      'flags': '{}',
      'steps': <String>[],
    });
    final state = AppState();
    await state.load();
    return state;
  }

  Future<List<String>> render(WidgetTester tester, AppState state) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      locale: Locale(state.lang),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('en'), Locale('ar')],
      home: FoodsPage(state: state),
    ));
    await tester.pump(const Duration(milliseconds: 200));
    return tester
        .widgetList<Text>(find.byType(Text))
        .map((text) => text.data ?? '')
        .toList();
  }

  testWidgets('the page says when it was reviewed, in both languages',
      (tester) async {
    var texts = await render(tester, await appState('en'));
    expect(texts.join(' '), contains('Reviewed 20 December 2026'));
    expect(texts.join(' '), contains('NHS'));
    texts = await render(tester, await appState('ar'));
    expect(texts.join(' '), contains('رُوجعت في 20 ديسمبر 2026'));
    expect(texts.join(' '), contains('الصحة البريطانية'));
  });

  testWidgets('every row on screen carries its source line', (tester) async {
    await render(tester, await appState('en'));
    final sourceLines = tester
        .widgetList<Text>(find.byType(Text))
        .map((text) => text.data ?? '')
        .where((text) => text.contains('read 20 December 2026'))
        .length;
    expect(sourceLines, greaterThanOrEqualTo(3),
        reason: 'rows are drawn without the body they came from');
  });

  testWidgets('a search with no match says so rather than showing a blank list',
      (tester) async {
    await render(tester, await appState('en'));
    await tester.enterText(find.byType(TextField), 'zzzz');
    await tester.pumpAndSettle();
    expect(find.textContaining('Nothing found'), findsOneWidget);
  });

  // The noun after من follows the total, and the boundary is at ten and
  // eleven. A literal طعاماً for every total is right at eleven and wrong at
  // three, which is the kind of defect that only shows up once a list shrinks.
  test('the food count agrees with the total at the boundary', () {
    expect(foodsCount(3, 3, 'ar'), '3 من 3 أطعمة');
    expect(foodsCount(5, 10, 'ar'), '5 من 10 أطعمة');
    expect(foodsCount(9, 11, 'ar'), '9 من 11 طعاماً');
    expect(foodsCount(9, 12, 'ar'), '9 من 12 طعاماً');
    expect(foodsCount(1, 1, 'ar'), '1 من 1 طعام');
    expect(foodsCount(1, 2, 'ar'), '1 من 2 طعامين');
    expect(foodsCount(3, 3, 'en'), '3 of 3 foods');
  });
}
