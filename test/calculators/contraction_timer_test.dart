import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/calculators/contraction_timer.dart';

/// A contraction that starts at [start] and lasts [seconds].
Contraction at(DateTime start, int seconds) => Contraction(
      start: start,
      end: start.add(Duration(seconds: seconds)),
    );

void main() {
  group('one contraction', () {
    test('a length that crosses a minute boundary is not rounded down', () {
      // 10:59:30 to 11:00:45 is 75 seconds: one minute and fifteen seconds, not
      // one minute and not two.
      final contraction = at(DateTime(2026, 12, 27, 10, 59, 30), 75);
      expect(contraction.length.inSeconds, 75);
    });

    test('a contraction of exactly one minute is exactly sixty seconds', () {
      final contraction = at(DateTime(2026, 12, 27, 11, 0, 0), 60);
      expect(contraction.length.inSeconds, 60);
    });
  });

  group('how far apart they are', () {
    final first = at(DateTime(2026, 12, 27, 10, 58, 0), 50);
    final second = at(DateTime(2026, 12, 27, 11, 2, 30), 70);
    final third = at(DateTime(2026, 12, 27, 11, 7, 0), 70);
    final log = ContractionLog([first, second, third]);

    test('apart is start to start, not the rest between them', () {
      // The second starts 4 minutes 30 seconds after the first started, even
      // though only 3 minutes 40 seconds passed between the end of one and the
      // start of the next.
      expect(log.apartBefore(1)!.inSeconds, 270);
      expect(log.apartBefore(2)!.inSeconds, 270);
    });

    test('the first contraction of the log has no gap before it', () {
      expect(log.apartBefore(0), isNull);
    });

    test('a gap that crosses a minute boundary keeps its seconds', () {
      final a = at(DateTime(2026, 12, 27, 10, 59, 40), 40);
      final b = at(DateTime(2026, 12, 27, 11, 4, 10), 40);
      final crossing = ContractionLog([a, b]);
      expect(crossing.apartBefore(1)!.inSeconds, 270,
          reason: '10:59:40 to 11:04:10 is four minutes thirty seconds');
    });
  });

  group('the last hour', () {
    final now = DateTime(2026, 12, 27, 11, 30);
    final old = at(DateTime(2026, 12, 27, 10, 29), 50);
    final inside = at(DateTime(2026, 12, 27, 10, 31), 60);
    final middle = at(DateTime(2026, 12, 27, 11, 0), 70);
    final last = at(DateTime(2026, 12, 27, 11, 25), 70);
    final log = ContractionLog([old, inside, middle, last]);

    test('the window is on the start, and an hour means an hour', () {
      final recent = log.inLastHour(now);
      expect(recent.length, 3, reason: 'the 10:29 one is 61 minutes back');
      expect(recent.first.start, inside.start);
      expect(recent.last.start, last.start);
    });

    test('the average length is over the ones in the hour', () {
      expect(log.averageLength(now)!.inSeconds, 67,
          reason: '(60 + 70 + 70) / 3 is 66.6 seconds, which rounds to 67');
    });

    test('the average gap is start to start across the hour', () {
      // 10:31 to 11:25 is 54 minutes over two gaps: 27 minutes each.
      expect(log.averageApart(now)!.inSeconds, 1620);
    });

    test('one contraction in the hour has a length but no gap yet', () {
      final single = ContractionLog([last]);
      expect(single.averageLength(now)!.inSeconds, 70);
      expect(single.averageApart(now), isNull);
    });

    test('nothing in the hour is an empty list, not a crash', () {
      final empty = ContractionLog([old]);
      expect(empty.inLastHour(now), isEmpty);
      expect(empty.averageLength(now), isNull);
      expect(empty.averageApart(now), isNull);
    });

    test('a contraction that started in the future is not in the hour', () {
      final future = at(now.add(const Duration(minutes: 5)), 60);
      expect(ContractionLog([future]).inLastHour(now), isEmpty);
    });
  });

  group('what is stored', () {
    test('a contraction survives being written down and read back', () {
      final original = at(DateTime(2026, 12, 27, 10, 59, 30), 75);
      final decoded = Contraction.decode(original.encode());
      expect(decoded, isNotNull);
      expect(decoded!.start, original.start);
      expect(decoded.end, original.end);
    });

    test('a broken row is dropped rather than taken as a contraction', () {
      expect(Contraction.decode(null), isNull);
      expect(Contraction.decode([1]), isNull);
      expect(Contraction.decode(['x', 'y']), isNull);
      expect(
        Contraction.decode([2000, 1000]),
        isNull,
        reason: 'an end before the start is not a contraction',
      );
    });
  });
}
