// The same page in three countries, captured so the number can be seen rather
// than argued about: the UK where the app was written, Turkey where its only
// reader is, and a country the table has not checked, where the page must say
// nothing rather than print a number that does not answer.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/pp_danger_page.dart';

Future<void> _loadFonts() async {
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root != null) {
    final icons =
        File('$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
    if (icons.existsSync()) {
      final iconLoader = FontLoader('MaterialIcons')
        ..addFont(Future.value(ByteData.view(icons.readAsBytesSync().buffer)));
      await iconLoader.load();
    }
  }
  final loader = FontLoader('Almarai');
  for (final f in [
    'assets/fonts/almarai/Almarai-Regular.ttf',
    'assets/fonts/almarai/Almarai-Bold.ttf',
  ]) {
    loader.addFont(Future.value(ByteData.view(File(f).readAsBytesSync().buffer)));
  }
  await loader.load();
}

Future<AppState> _state(String country, String locale) async {
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'locale': locale,
    'flags': '{}',
    'steps': <String>[],
    'entries': '[]',
  });
  final state = AppState();
  await state.load();
  await state.setCountry(country);
  return state;
}

void main() {
  setUpAll(_loadFonts);

  for (final c in const [
    ['GB', 'en'],
    ['TR', 'en'],
    ['TR', 'ar'],
    ['EG', 'en'],
  ]) {
    testWidgets('the danger page in ${c[0]} (${c[1]})', (tester) async {
      tester.view.physicalSize = const Size(390 * 2, 900 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);
      final state = await _state(c[0], c[1]);
      await tester.pumpWidget(MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: buildTheme(spec, lang: c[1]),
        home: PpDangerPage(state: state),
      ));
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('shots/country_danger_${c[0]}_${c[1]}.png'),
      );
    });
  }
}
