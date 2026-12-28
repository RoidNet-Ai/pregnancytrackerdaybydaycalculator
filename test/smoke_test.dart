import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pregnancytrackerdaybydaycalculator/app.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/art/motion.dart';

void main() {
  // Every drawing in the app holds its settled pose in tests: a repeating
  // animation and pumpAndSettle cannot both be right.
  setUp(() => artMotionPausedForTests = true);

  // The first run used to be the home screen with a disclaimer dialog over it.
  // It is three panels now, so this checks the two things that matter about the
  // change: a fresh install opens on the intro, and the intro leads to the home
  // screen rather than to a dead end.
  testWidgets('a fresh install opens on the intro, and the intro leads home',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final state = AppState();
    await state.load();
    await tester.pumpWidget(AppRoot(state: state));
    await tester.pumpAndSettle();

    expect(state.onboarded, isFalse);
    expect(find.text('Your week, in one page'), findsOneWidget);
    expect(find.text(shortName('en')), findsNothing,
        reason: 'the home screen is behind the intro, not under a dialog');

    // Three panels, then the home screen.
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Know what is coming'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('The signs that mean call today'), findsOneWidget);
    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();

    expect(state.onboarded, isTrue);
    expect(find.text(shortName('en')), findsOneWidget);
    // The tagline is not on the home screen any more: it was a second line
    // under the app name saying what the app is, on a screen whose job is to
    // say where she is this week. It lives in About, where someone is reading
    // about the app rather than using it.
    expect(find.text(spec.taglineEn), findsNothing);
  });
}
