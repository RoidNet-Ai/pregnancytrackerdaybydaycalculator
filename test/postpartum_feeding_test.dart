import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/pp_feeding.dart';

PpFeed feed(DateTime at, {int minutes = 20, PpSide side = PpSide.left, PpFeedKind kind = PpFeedKind.breast}) =>
    PpFeed(id: at.toIso8601String(), at: at, kind: kind, side: side, minutes: minutes);

void main() {
  test('the summary crosses midnight instead of resetting at it', () {
    final now = DateTime(2026, 12, 28, 0, 30);
    final feeds = [
      feed(DateTime(2026, 12, 27, 18, 0), minutes: 20, side: PpSide.right),
      feed(DateTime(2026, 12, 27, 21, 30), minutes: 15, side: PpSide.left),
      feed(DateTime(2026, 12, 28, 0, 10), minutes: 10, side: PpSide.right),
    ];
    final summary = ppSummariseFeeds(feeds, now);
    expect(summary.count, 3, reason: 'all three are inside the last 24 hours');
    expect(summary.totalMinutes, 45);
    expect(summary.longestGap, const Duration(hours: 3, minutes: 30));
    expect(summary.lastSide, PpSide.right);
    expect(summary.lastAt, DateTime(2026, 12, 28, 0, 10));
  });

  test('a feed older than 24 hours is outside the window but still last-known side', () {
    final now = DateTime(2026, 12, 28, 12, 0);
    final feeds = [
      feed(DateTime(2026, 12, 26, 20, 0), side: PpSide.left),
      feed(DateTime(2026, 12, 28, 6, 0), side: PpSide.right),
    ];
    final summary = ppSummariseFeeds(feeds, now);
    expect(summary.count, 1);
    expect(summary.totalMinutes, 20);
    expect(summary.longestGap, isNull, reason: 'one feed has no gap');
    expect(summary.lastSide, PpSide.right);
  });

  test('a feed in the future is not counted as done', () {
    final now = DateTime(2026, 12, 28, 9, 0);
    final summary = ppSummariseFeeds([feed(DateTime(2026, 12, 28, 10, 0))], now);
    expect(summary.count, 0);
    expect(summary.lastAt, isNull);
  });

  test('a bottle feed leaves the last side unknown rather than guessing', () {
    final now = DateTime(2026, 12, 28, 9, 0);
    final summary = ppSummariseFeeds(
      [feed(DateTime(2026, 12, 28, 8, 0), side: PpSide.none, kind: PpFeedKind.bottle)],
      now,
    );
    expect(summary.lastSide, isNull);
    expect(summary.count, 1);
  });

  test('the window boundary is exclusive at the start and inclusive at the end', () {
    final now = DateTime(2026, 12, 28, 12, 0);
    final exactly24 = feed(DateTime(2026, 12, 27, 12, 0));
    final justInside = feed(DateTime(2026, 12, 27, 12, 1));
    expect(ppSummariseFeeds([exactly24], now).count, 0);
    expect(ppSummariseFeeds([justInside], now).count, 1);
  });
}
