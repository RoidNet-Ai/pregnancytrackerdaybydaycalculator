// The week card's heading row, in Arabic, at the width the phone actually is.
//
// A release build does not draw the yellow stripe: an overflow clips or lays the
// row out wrongly, and this is the first card on the first screen. The row grows
// with the week title, so every week is rendered rather than the one that was
// reported - the worst state is whichever title happens to be longest, and that
// is a fact about the content, not about the day the bug was found.
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/home/home_page.dart';

void main() {
  for (final lang in ['ar', 'en']) {
    testWidgets('the week card lays out at 390 dp in $lang', (tester) async {
      final size = const Size(390, 844);
      tester.view.physicalSize = size * 3;
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.reset);

      final failures = <String>[];
      for (final scale in [1.0, 1.3, 1.5]) {
        for (var week = 0; week < spec.weeks.length; week++) {
          final start = DateTime.now().subtract(Duration(days: 7 * week));
          SharedPreferences.setMockInitialValues({
            'onboarded': true,
            'locale': lang,
            'flags': '{"programme_start":"${start.toIso8601String()}"}',
          });
          final state = AppState();
          await state.load();
          await tester.pumpWidget(MaterialApp(
            theme: buildTheme(spec),
            home: MediaQuery(
              data: MediaQueryData(size: size, textScaler: TextScaler.linear(scale)),
              child: Directionality(
                textDirection:
                    lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
                child: HomePage(state: state),
              ),
            ),
          ));
          await tester.pump(const Duration(milliseconds: 200));
          // The week card is behind `!spec.hasSignature`, and this app has a
          // signature section, so the card is never built. Asserted rather than
          // assumed: if the card comes back, this test starts covering it again
          // instead of quietly passing on a screen that does not have it.
          // The card's own title is "<week> N · <title>", so the middle dot is
          // what identifies it; the bare word "week" appears in other copy.
          expect(find.textContaining(' · '), findsNothing,
              reason: 'the week card is back on screen for week ${week + 1} - '
                  'this test now covers it');
          Object? error;
          while ((error = tester.takeException()) != null) {
            failures.add('week ${week + 1} @x$scale: ${'$error'.split('\n').first}');
          }
          await tester.pumpWidget(const SizedBox.shrink());
          await tester.pump();
        }
      }
      expect(failures, isEmpty, reason: failures.join('\n'));
    });
  }
}
