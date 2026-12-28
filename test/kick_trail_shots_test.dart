// Her day as a day: the semicircle, her sessions along it, the dot at now.
// Both languages, one session, no sessions, and the geometry that keeps a short
// session visible without moving the minute it ended.
//
//   flutter test --update-goldens test/kick_trail_shots_test.dart
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/kick_trail.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';

Future<void> _loadFonts() async {
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root != null) {
    final icons = File('$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
    if (icons.existsSync()) {
      await (FontLoader('MaterialIcons')
            ..addFont(Future.value(ByteData.view(icons.readAsBytesSync().buffer))))
          .load();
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

class _RecordOnly extends GoldenFileComparator {
  @override
  Future<bool> compare(Uint8List imageBytes, Uri golden) async {
    final file = File('test/${golden.path}');
    file.parent.createSync(recursive: true);
    file.writeAsBytesSync(imageBytes);
    return true;
  }

  @override
  Future<void> update(Uri golden, Uint8List imageBytes) => compare(imageBytes, golden);

  @override
  Uri getTestUri(Uri key, int? version) => key;
}

DateTime _at(int minutes) => DateTime(2026, 12, 28).add(Duration(minutes: minutes));

/// Three sessions in one day: twenty-two minutes before breakfast, two minutes
/// at midday, half an hour in the afternoon. The gaps are the shape.
List<CountSpan> _day() => [
      CountSpan(start: _at(432), end: _at(454)),
      CountSpan(start: _at(665), end: _at(667)),
      CountSpan(start: _at(800), end: _at(830)),
    ];

Widget _screen(String lang, List<CountSpan> sessions, {VoidCallback? onTap}) {
  final ar = lang == 'ar';
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: buildTheme(spec, lang: lang),
    home: Builder(
      builder: (context) {
        final theme = Theme.of(context);
        final scheme = theme.colorScheme;
        return Scaffold(
          backgroundColor: const Color(0xFFEDF3F2),
          body: Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(ar ? '18' : '18',
                    textAlign: ar ? TextAlign.right : TextAlign.left,
                    style: theme.textTheme.displaySmall
                        ?.copyWith(fontWeight: FontWeight.w700)),
                Text(ar ? 'حتى الآن' : 'so far',
                    textAlign: ar ? TextAlign.right : TextAlign.left,
                    style: theme.textTheme.bodySmall),
                const SizedBox(height: 12),
                // The card is the control. There is no button under it: the day
                // is what she presses, so the whole drawing is the target.
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: onTap ?? () {},
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(6, 10, 6, 6),
                      child: SizedBox(
                        height: 176,
                        child: KickTrail(
                          sessions: sessions,
                          rtl: ar,
                          now: _at(875),
                          daylight: const Color(0xFFE0A050),
                          emptyLabel: ar ? 'لم تعُدّي اليوم بعد' : 'nothing counted today yet',
                          promptLabel: ar ? 'اضغطي على اليوم لتبدأي' : 'tap the day to start',
                          semanticsLabel: (n, first, last, longest) => ar
                              ? '$n جلسات، من ${KickTrailPainter.clock(first, spoken: true)} إلى ${KickTrailPainter.clock(last, spoken: true)}، أطولها $longest دقيقة'
                              : '$n sessions, from ${KickTrailPainter.clock(first, spoken: true)} to ${KickTrailPainter.clock(last, spoken: true)}, the longest $longest minutes',
                        ),
                      ),
                    ),
                  ),
                ),
                if (sessions.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(4, 10, 4, 0),
                    // The sentence under the drawing: the session times live
                    // here, where "from" and "to" mean something, built from
                    // the same values the arcs are built from.
                    child: Text(
                      ar
                          ? 'جلسات اليوم: ${sessions.length}، من ${KickTrailPainter.clock(sessions.first.start)} إلى ${KickTrailPainter.clock(sessions.map((s) => s.end).reduce((a, b) => a.isAfter(b) ? a : b))}، أطولها ${sessions.map((s) => s.end.difference(s.start).inMinutes).reduce((a, b) => a > b ? a : b)} دقيقة'
                          : '${sessions.length} sessions today, from ${KickTrailPainter.clock(sessions.first.start)} to ${KickTrailPainter.clock(sessions.map((s) => s.end).reduce((a, b) => a.isAfter(b) ? a : b))}, the longest ${sessions.map((s) => s.end.difference(s.start).inMinutes).reduce((a, b) => a > b ? a : b)} minutes',
                      textAlign: ar ? TextAlign.right : TextAlign.left,
                      style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    ),
  );
}

void main() {
  setUpAll(_loadFonts);
  setUpAll(() => goldenFileComparator = _RecordOnly());

  for (final lang in ['en', 'ar']) {
    for (final which in ['day', 'one', 'none']) {
      testWidgets('kick trail $lang $which', (tester) async {
        tester.view.physicalSize = const Size(390 * 2, 844 * 2);
        tester.view.devicePixelRatio = 2.0;
        addTearDown(tester.view.reset);
        final sessions = switch (which) {
          'day' => _day(),
          'one' => [_day().first],
          _ => <CountSpan>[],
        };
        await tester.pumpWidget(_screen(lang, sessions));
        await tester.pump(const Duration(milliseconds: 900));
        expect(tester.takeException(), isNull);
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('shots/art/kick_${which}_$lang.png'),
        );
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }
  }

  testWidgets('the empty day is the control, and it says so', (tester) async {
    var taps = 0;
    await tester.pumpWidget(_screen('en', const [], onTap: () => taps++));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.byType(FilledButton), findsNothing);
    await tester.tap(find.byType(KickTrail));
    expect(taps, 1);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  test('a widened arc keeps its end where the time says', () {
    final short = CountSpan(start: _at(600), end: _at(601));
    final arc = KickTrailPainter.arcFor(short);
    final endAngle = KickTrailPainter.angleForHour(10 + 1 / 60);
    expect(arc.end, moreOrLessEquals(endAngle, epsilon: 0.0001));
    expect(arc.end - arc.start,
        moreOrLessEquals(KickTrailPainter.minArcAngle, epsilon: 0.0001));

    // A long session is not widened at all: its arc is its own duration.
    final long = CountSpan(start: _at(600), end: _at(660));
    final longArc = KickTrailPainter.arcFor(long);
    expect(longArc.start, moreOrLessEquals(KickTrailPainter.angleForHour(10), epsilon: 0.0001));
    expect(longArc.end, moreOrLessEquals(KickTrailPainter.angleForHour(11), epsilon: 0.0001));
  });

  test('midnight is at both ends of the arc and noon at the top', () {
    expect(KickTrailPainter.angleForHour(0), moreOrLessEquals(3.14159, epsilon: 0.001));
    expect(KickTrailPainter.angleForHour(24), moreOrLessEquals(6.28318, epsilon: 0.001));
    expect(KickTrailPainter.angleForHour(12), moreOrLessEquals(4.71238, epsilon: 0.001));
    // The point at noon is above the centre, which is what makes it a day.
    final noon = KickTrailPainter.pointForAngle(KickTrailPainter.angleForHour(12));
    expect(noon.dy, lessThan(60));
  });

  testWidgets('the screen reader sentence is built from the drawing\'s own data', (tester) async {
    final said = <String>[];
    await tester.pumpWidget(MaterialApp(
      home: Builder(
        builder: (context) => KickTrail(
          sessions: _day(),
          rtl: false,
          now: _at(875),
          daylight: const Color(0xFFE0A050),
          emptyLabel: 'nothing counted today yet',
          semanticsLabel: (n, first, last, longest) {
            final text = '$n sessions, ${KickTrailPainter.clock(first, spoken: true)} to '
                '${KickTrailPainter.clock(last, spoken: true)}, longest $longest minutes';
            said.add(text);
            return text;
          },
        ),
      ),
    ));
    await tester.pump(const Duration(milliseconds: 900));
    expect(said, isNotEmpty);
    expect(said.first, '3 sessions, 07:12 to 13:50, longest 30 minutes');
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a day with no sessions says the empty line, not a shape', (tester) async {
    var called = false;
    await tester.pumpWidget(MaterialApp(
      home: Builder(
        builder: (context) => KickTrail(
          sessions: const [],
          rtl: false,
          now: _at(875),
          daylight: const Color(0xFFE0A050),
          emptyLabel: 'nothing counted today yet',
          semanticsLabel: (n, first, last, longest) {
            called = true;
            return 'shape';
          },
        ),
      ),
    ));
    await tester.pump();
    expect(called, isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a finished session adds an arc and starts nothing', (tester) async {
    tester.view.physicalSize = const Size(390 * 2, 844 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);
    final day = _day();
    await tester.pumpWidget(_screen('en', day));
    await tester.pumpAndSettle();
    await tester.pumpWidget(_screen('en', [...day, CountSpan(start: _at(900), end: _at(912))]));
    await tester.pump();
    expect(tester.binding.hasScheduledFrame, isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
