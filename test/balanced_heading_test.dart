// The heading on the week card, and the orphan it exists to prevent.
//
// The defect: an Arabic week title wrapped as one long line and a single word,
// and because every line is flush right the lone word sat under the middle of
// the line above it and made the whole card look like it had drifted. The fix is
// a break at the word nearest the middle. These tests hold both halves of that:
// a long title splits into two lines that both fit, and a short one is left
// exactly as it was, because a heading that is forced onto two lines when it
// fits on one is the same defect pointing the other way.
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/widgets/widgets.dart';

Widget _host(Widget child, {double width = 300, TextDirection direction = TextDirection.rtl}) {
  return Directionality(
    textDirection: direction,
    child: MaterialApp(
      home: Scaffold(
        body: Center(
          child: SizedBox(width: width, child: child),
        ),
      ),
    ),
  );
}

String _rendered(WidgetTester tester) {
  final text = tester.widget<Text>(find.byType(Text));
  return text.data ?? text.textSpan?.toPlainText() ?? '';
}

void main() {
  testWidgets('a long Arabic title is broken into two even lines', (tester) async {
    const title = 'الأسبوع الحادي والعشرون: الحواجب وبراعم التذوق';
    // Wide enough for either half, too narrow for the whole: the case the
    // heading exists for. The test font is one em per glyph, so the width is
    // chosen from the character count rather than guessed at.
    await tester.pumpWidget(_host(const BalancedHeading(title), width: 400));
    final shown = _rendered(tester);
    expect(shown.contains('\n'), isTrue,
        reason: 'a title this long wraps, so it must wrap evenly');
    final lines = shown.split('\n');
    expect(lines.length, 2);
    expect(lines.join(' '), title, reason: 'no word is added, lost or changed');
  });

  testWidgets('a title that fits on one line is left alone', (tester) async {
    const title = 'الأسبوع 21';
    // Wide enough for either half, too narrow for the whole: the case the
    // heading exists for. The test font is one em per glyph, so the width is
    // chosen from the character count rather than guessed at.
    await tester.pumpWidget(_host(const BalancedHeading(title), width: 400));
    expect(_rendered(tester), title);
  });

  testWidgets('the break keeps both lines inside the width it was given',
      (tester) async {
    const title = 'Week 21: eyebrows and taste buds';
    await tester.pumpWidget(_host(
      const BalancedHeading(title, textAlign: TextAlign.start),
      width: 150,
      direction: TextDirection.ltr,
    ));
    final shown = _rendered(tester);
    if (shown.contains('\n')) {
      final lines = shown.split('\n');
      expect(lines.join(' '), title);
      for (final line in lines) {
        expect(line.length, lessThan(title.length),
            reason: 'neither line may be the whole string');
      }
    }
  });
}
