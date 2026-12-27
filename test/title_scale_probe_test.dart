import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/home/home_page.dart';

void main() {
  testWidgets('the app bar title at three text scales', (tester) async {
    SharedPreferences.setMockInitialValues({
      'onboarded': true, 'locale': 'en', 'flags': '{}', 'steps': <String>[], 'entries': '[]',
    });
    final state = AppState();
    await state.load();
    for (final scale in [1.0, 1.3, 2.0]) {
      await tester.pumpWidget(MaterialApp(
        theme: buildTheme(spec, lang: 'en'),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
          child: child!,
        ),
        home: HomePage(state: state),
      ));
      await tester.pump(const Duration(milliseconds: 100));
      final title = find.text("Pregnancy Tracker");
      final size = tester.getSize(title);
      final bar = tester.getSize(find.byType(AppBar));
      // ignore: avoid_print
      print('SCALE $scale: title ${size.width.toStringAsFixed(1)} x ${size.height.toStringAsFixed(1)}, bar ${bar.height.toStringAsFixed(1)}');
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });
}
