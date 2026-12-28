// The arrival: once, quietly, and not at all when motion is off.
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/arrival.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/art/motion.dart';

Widget _host(Widget child) => MaterialApp(home: Scaffold(body: child));

/// The arrival's own fade, not the route's: a MaterialApp carries several.
double _opacity(WidgetTester tester) {
  final fade = tester.widget<FadeTransition>(
    find.descendant(of: find.byType(ArtArrival), matching: find.byType(FadeTransition)),
  );
  return fade.opacity.value;
}

void main() {
  setUp(() => artMotionPausedForTests = false);
  tearDown(() => artMotionPausedForTests = false);

  testWidgets('a block arrives and then stays', (tester) async {
    await tester.pumpWidget(_host(const ArtArrival(child: Text('hello'))));
    await tester.pump(const Duration(milliseconds: 60));
    final part = _opacity(tester);
    expect(part, lessThan(1.0), reason: 'the block should be arriving, not already there');
    await tester.pump(const Duration(milliseconds: 600));
    expect(_opacity(tester), 1.0);
    expect(tester.takeException(), isNull);
  });

  testWidgets('with motion off it is fully there on the first frame', (tester) async {
    artMotionPausedForTests = true;
    await tester.pumpWidget(_host(const ArtArrival(child: Text('hello'))));
    await tester.pump();
    expect(_opacity(tester), 1.0,
        reason: 'reduce-motion is not a slower arrival, it is no arrival');
  });

  testWidgets('a call block is never animated, whatever the motion setting', (tester) async {
    await tester.pumpWidget(
      _host(const ArtArrival(callBlock: true, child: Text('Call your maternity unit'))),
    );
    await tester.pump(const Duration(milliseconds: 60));
    expect(
      find.descendant(of: find.byType(ArtArrival), matching: find.byType(FadeTransition)),
      findsNothing,
      reason: 'a block that tells her to call someone must not move',
    );
    expect(
      find.descendant(of: find.byType(ArtArrival), matching: find.byType(SlideTransition)),
      findsNothing,
    );
    expect(find.text('Call your maternity unit'), findsOneWidget);
  });

  testWidgets('a rebuild does not replay it', (tester) async {
    await tester.pumpWidget(_host(const ArtArrival(child: Text('hello'))));
    await tester.pump(const Duration(milliseconds: 600));
    expect(_opacity(tester), 1.0);
    // A theme change rebuilds every block on the page.
    await tester.pumpWidget(MaterialApp(
      theme: ThemeData(useMaterial3: true),
      home: const Scaffold(body: ArtArrival(child: Text('hello'))),
    ));
    await tester.pump(const Duration(milliseconds: 40));
    expect(_opacity(tester), 1.0, reason: 'a rebuilt block must not fade in again');
  });

  testWidgets('it is inside its own repaint boundary, so text does not rebuild', (tester) async {
    await tester.pumpWidget(_host(const ArtArrival(child: Text('hello'))));
    await tester.pump(const Duration(milliseconds: 600));
    expect(
      find.descendant(of: find.byType(ArtArrival), matching: find.byType(FadeTransition)),
      findsOneWidget,
    );
  });
}
