/// The feeding log: what was fed, when, from which side, for how long.
///
/// Every app in this category makes a tired mother count. The one thing she
/// cannot remember at four in the morning is which side she used last, and the
/// one thing she is asked at every appointment is how many feeds and how long.
/// So the log answers both without her doing arithmetic, and the summary is
/// computed from the log rather than typed in beside it.
///
/// Stored on the phone only. There is no account and nothing is uploaded.
library;

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

enum PpFeedKind { breast, bottle, expressed, mixed }

enum PpSide { left, right, both, none }

/// One feed.
class PpFeed {
  const PpFeed({
    required this.id,
    required this.at,
    required this.kind,
    required this.side,
    required this.minutes,
    this.note = '',
  });

  final String id;

  /// When the feed started.
  final DateTime at;
  final PpFeedKind kind;
  final PpSide side;
  final int minutes;
  final String note;

  Map<String, Object?> toJson() => {
        'id': id,
        'at': at.toIso8601String(),
        'kind': kind.name,
        'side': side.name,
        'minutes': minutes,
        'note': note,
      };

  /// A stored row that cannot be read comes back null and is dropped on its
  /// own, rather than being repaired into a feed that never happened. A log
  /// that invents a feed is worse than a log with a gap in it.
  static PpFeed? fromJson(Map<String, Object?> json) {
    final id = json['id'];
    final at = json['at'];
    final minutes = json['minutes'];
    if (id is! String || at is! String || minutes is! int) return null;
    final parsed = DateTime.tryParse(at);
    if (parsed == null) return null;
    return PpFeed(
      id: id,
      at: parsed,
      kind: PpFeedKind.values.firstWhere(
        (k) => k.name == json['kind'],
        orElse: () => PpFeedKind.breast,
      ),
      side: PpSide.values.firstWhere(
        (s) => s.name == json['side'],
        orElse: () => PpSide.none,
      ),
      minutes: minutes,
      note: (json['note'] as String?) ?? '',
    );
  }
}

/// What the last window of the log adds up to.
class PpFeedSummary {
  const PpFeedSummary({
    required this.count,
    required this.totalMinutes,
    required this.longestGap,
    required this.lastSide,
    required this.lastAt,
  });

  /// Feeds whose start falls inside the window.
  final int count;
  final int totalMinutes;

  /// The longest stretch between two consecutive feeds that both started
  /// inside the window, or null when fewer than two did. Null is not zero: a
  /// single feed has no gap, and printing "0 min" would read as a very short
  /// one.
  final Duration? longestGap;

  /// The side used at the most recent feed at or before now, or null when that
  /// feed was not from the breast.
  final PpSide? lastSide;

  /// When that feed started, or null when there is none.
  final DateTime? lastAt;
}

/// The summary of [feeds] over the [window] that ends at [now].
///
/// The window is a rolling 24 hours, not a calendar day: at 00:30 the feeds
/// that matter are the ones from yesterday evening, and a summary that reset at
/// midnight would tell a mother at half past midnight that she has fed her baby
/// zero times.
PpFeedSummary ppSummariseFeeds(
  List<PpFeed> feeds,
  DateTime now, {
  Duration window = const Duration(hours: 24),
}) {
  final from = now.subtract(window);
  final inside = feeds
      .where((f) => !f.at.isAfter(now) && f.at.isAfter(from))
      .toList()
    ..sort((a, b) => a.at.compareTo(b.at));

  var total = 0;
  Duration? longest;
  for (var i = 0; i < inside.length; i++) {
    total += inside[i].minutes;
    if (i == 0) continue;
    final gap = inside[i].at.difference(inside[i - 1].at);
    if (longest == null || gap > longest) longest = gap;
  }

  final past = feeds.where((f) => !f.at.isAfter(now)).toList()
    ..sort((a, b) => a.at.compareTo(b.at));
  final last = past.isEmpty ? null : past.last;

  return PpFeedSummary(
    count: inside.length,
    totalMinutes: total,
    longestGap: longest,
    lastSide: last == null || last.side == PpSide.none ? null : last.side,
    lastAt: last?.at,
  );
}

/// The feed log, kept in shared_preferences under its own key.
///
/// Its own key, not the app's `entries`: the log is a different record with a
/// different shape, and folding it into the daily log would mean one corrupt
/// value taking both.
class PpFeedStore {
  PpFeedStore([SharedPreferences? prefs]) : _prefs = prefs;

  static const String key = 'pp_feeds_v1';

  /// A year of feeds is far more than a phone needs to keep, and an unbounded
  /// list would grow until the write is slow. The oldest beyond this go.
  static const int limit = 2000;

  SharedPreferences? _prefs;

  Future<List<PpFeed>> load() async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    final raw = prefs.getString(key);
    if (raw == null || raw.isEmpty) return [];
    final Object? decoded = jsonDecode(raw);
    if (decoded is! List) return [];
    final feeds = <PpFeed>[];
    for (final item in decoded) {
      if (item is! Map) continue;
      final feed = PpFeed.fromJson(Map<String, Object?>.from(item));
      if (feed != null) feeds.add(feed);
    }
    feeds.sort((a, b) => b.at.compareTo(a.at));
    return feeds;
  }

  Future<void> save(List<PpFeed> feeds) async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    final sorted = [...feeds]..sort((a, b) => b.at.compareTo(a.at));
    await prefs.setString(
      key,
      jsonEncode(sorted.take(limit).map((f) => f.toJson()).toList()),
    );
  }
}
