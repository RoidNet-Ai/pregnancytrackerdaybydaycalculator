// Her saved mood checks, drawn as marks in three lanes.
//
//   flutter test --update-goldens test/mood_shots_test.dart
//
// The records are not built by hand here: they are written through
// PpMoodStore and read back through its own load(), because the drawing's
// input is whatever that store returns, and a harness that invents a tidier
// list cannot fail on the list the app actually gives.
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/mood_line.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/pp_mood.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/postpartum_strings.dart';

Future<void> _loadFonts() async {
  final loader = FontLoader('Almarai');
  for (final f in [
    'assets/fonts/almarai/Almarai-Regular.ttf',
    'assets/fonts/almarai/Almarai-Bold.ttf',
  ]) {
    loader.addFont(Future.value(ByteData.view(File(f).readAsBytesSync().buffer)));
  }
  await loader.load();
}

/// A check, scored the way the app scores it, so the band is the app's verdict
/// and not a value the harness picked to look right.
PpMoodRecord _check({
  required DateTime at,
  required String kind,
  required List<int> answers,
}) {
  final result = kind == 'daily' ? ppScoreDailyMood(answers) : ppScoreMood(answers);
  return PpMoodRecord(
    at: at,
    kind: kind,
    total: result.total,
    band: result.band,
    harm: result.harm,
  );
}

/// The app's own store, written and read back.
Future<List<PpMoodRecord>> _saved(List<PpMoodRecord> records) async {
  SharedPreferences.setMockInitialValues({});
  final store = PpMoodStore();
  for (final r in records) {
    await store.add(r);
  }
  return PpMoodStore().load();
}

/// The same mapping the page does, through the same function, so the mapping is
/// what gets tested rather than a copy of it.
List<MoodMark> _marks(List<PpMoodRecord> records) => [
      for (final r in records) MoodMark(at: r.at, lane: moodLaneFor(r.band.name)),
    ];

Widget _page(String lang, List<PpMoodRecord> records) {
  final ar = lang == 'ar';
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: buildTheme(spec, lang: lang),
    locale: Locale(lang),
    supportedLocales: const [Locale('en'), Locale('ar')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    home: Scaffold(
      backgroundColor: Colors.white,
      body: Builder(builder: (context) {
        final theme = Theme.of(context);
        return Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              pp('mood', lang),
              textAlign: ar ? TextAlign.right : TextAlign.left,
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 16),
            MoodLine(
              marks: _marks(records),
              rtl: ar,
              // The app has no sentence for this drawing yet; the page's own
              // word is the honest stand-in until strings.dart grows one.
              semanticsLabel: pp('mood', lang),
            ),
          ],
        ),
      );
      }),
    ),
  );
}

void main() {
  setUpAll(_loadFonts);

  final now = DateTime(2026, 12, 28, 10);

  final one = [
    _check(at: now, kind: 'daily', answers: [1, 0, 0]),
  ];

  final fortnight = [
    for (var day = 0; day < 14; day++)
      _check(
        at: now.subtract(Duration(days: 13 - day)),
        kind: day % 7 == 0 ? 'two_week' : 'daily',
        // The six-question checks take six answers and the daily ones three;
        // the app asserts on it, which is the point of scoring through it.
        answers: day % 7 == 0
            ? [1, 1, 0, 1, 0, 0]
            : switch (day % 5) {
                0 => [0, 0, 0],
                1 => [1, 1, 0],
                2 => [2, 1, 0],
                3 => [1, 0, 0],
                _ => [0, 1, 0],
              },
      ),
    // The record a naive implementation draws in the wrong lane: the lowest
    // total on the screen, and band today, because the harm question was
    // answered above "not at all". It belongs in the top lane.
    _check(at: now.subtract(const Duration(days: 2)), kind: 'daily', answers: [0, 0, 1]),
  ];

  for (final lang in ['en', 'ar']) {
    for (final entry in {'none': <PpMoodRecord>[], 'one': one, 'fortnight': fortnight}.entries) {
      testWidgets('mood marks ${entry.key} $lang', (tester) async {
        tester.view.physicalSize = const Size(390 * 2, 195 * 2);
        tester.view.devicePixelRatio = 2.0;
        addTearDown(tester.view.reset);
        final records = entry.value.isEmpty ? <PpMoodRecord>[] : await _saved(entry.value);
        expect(records.length, entry.value.length,
            reason: 'the store must give back what was written to it');
        await tester.pumpWidget(_page(lang, records));
        await tester.pump(const Duration(milliseconds: 1200));
        expect(tester.takeException(), isNull);
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('shots/art/mood_${entry.key}_$lang.png'),
        );
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }
  }

  test('the band decides the lane, not the total', () async {
    final records = await _saved(fortnight);
    final quiet = records.firstWhere((r) => r.harm);
    // The lowest total a check can carry and still be a harm answer is 1: the
    // harm question scores like the others, it just cannot be outvoted.
    expect(quiet.total, 1);
    expect(quiet.band, PpMoodBand.today, reason: 'this is the harm-override record');
    expect(moodLaneFor(quiet.band.name), 2,
        reason: 'a total of 1 with band today belongs in the top lane, above totals of 3 to 5');
    final lowest = records.where((r) => r.band == PpMoodBand.none).toList();
    expect(lowest, isNotEmpty);
    for (final r in lowest) {
      expect(moodLaneFor(r.band.name), 0);
    }
    // Two known days, so the position is checked and not only that it drew.
    final oldest = records.last.at;
    final newest = records.first.at;
    final firstX = MoodLine.xOf(
        at: oldest, oldest: oldest, newest: newest, width: 100, rtl: false);
    final lastX = MoodLine.xOf(
        at: newest, oldest: oldest, newest: newest, width: 100, rtl: false);
    expect(firstX, 0, reason: 'the oldest check sits at the left edge');
    expect(lastX, 100, reason: 'the newest check sits at the right edge');
    final mirrored = MoodLine.xOf(
        at: oldest, oldest: oldest, newest: newest, width: 100, rtl: true);
    expect(mirrored, 100, reason: 'in Arabic the oldest sits at the right edge');
  });
}
