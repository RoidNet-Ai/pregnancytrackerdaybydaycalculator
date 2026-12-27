// The frames this feature is looked at in.
//
// Run with: flutter test --update-goldens test/features/threeam/threeam_shots_test.dart
// The PNGs land in test/features/threeam/shots/ and are the app, not a mock of
// it: the same theme, the same font, the same content.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/threeam/threeam_content.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/threeam/threeam_entry_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/threeam/threeam_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/art/motion.dart';

Future<void> _loadFonts() async {
  final loader = FontLoader('Almarai');
  for (final f in [
    'assets/fonts/almarai/Almarai-Regular.ttf',
    'assets/fonts/almarai/Almarai-Bold.ttf',
  ]) {
    loader.addFont(Future.value(ByteData.view(File(f).readAsBytesSync().buffer)));
  }
  await loader.load();
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root == null) return;
  final icons =
      File('$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
  if (!icons.existsSync()) return;
  final iconLoader = FontLoader('MaterialIcons')
    ..addFont(Future.value(ByteData.view(icons.readAsBytesSync().buffer)));
  await iconLoader.load();
}

Future<AppState> _state(String locale) async {
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'locale': locale,
    'flags': '{}',
    'steps': <String>[],
    'entries': '[]',
  });
  final state = AppState();
  await state.load();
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

Future<void> _shoot(WidgetTester tester, Widget app, String name,
    {double height = 844}) async {
  tester.view.physicalSize = Size(390 * 2, height * 2);
  tester.view.devicePixelRatio = 2.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(app);
  await tester.pump(const Duration(milliseconds: 400));
  await expectLater(
    find.byType(MaterialApp),
    matchesGoldenFile('shots/$name.png'),
  );
}

void main() {
  // The night drawing on this page moves. A repeating animation and
  // pumpAndSettle cannot both be right, so the harness holds the settled pose
  // and the motion is asserted against the painter instead.
  setUp(() => artMotionPausedForTests = true);

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadFonts();
  });

  testWidgets('index, English', (tester) async {
    final state = await _state('en');
    await _shoot(tester, _app(state, ThreeAmPage(state: state)), 'index_en');
  });

  testWidgets('index, Arabic', (tester) async {
    final state = await _state('ar');
    await _shoot(tester, _app(state, ThreeAmPage(state: state)), 'index_ar');
  });

  testWidgets('one entry, English', (tester) async {
    final state = await _state('en');
    final entry = threeAmEntryById('bleeding')!;
    await _shoot(
      tester,
      _app(state, ThreeAmEntryPage(state: state, entry: entry)),
      'entry_bleeding_en',
      height: 1300,
    );
  });

  testWidgets('one entry, Arabic', (tester) async {
    final state = await _state('ar');
    final entry = threeAmEntryById('movements')!;
    await _shoot(
      tester,
      _app(state, ThreeAmEntryPage(state: state, entry: entry)),
      'entry_movements_ar',
      height: 1300,
    );
  });
}
