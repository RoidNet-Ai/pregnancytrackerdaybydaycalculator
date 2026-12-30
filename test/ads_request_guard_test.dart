import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Request-inflation guard (2026-12-30): ads load only near their
/// show, once in flight per format, with no reload-after-dismiss and
/// no retry loops. The old live build burned thousands of rewarded
/// loads with zero impressions; these source rules keep the rebuilt
/// app from re-growing that pattern.
void main() {
  String read(String path) => File(path).readAsStringSync();
  final lib = Directory('lib')
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart'))
      .toList();

  test('no fullscreen preload anywhere in lib', () {
    final offenders = <String>[];
    for (final f in lib) {
      final lines = f.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        if (lines[i].contains('FullscreenAds.preload')) {
          offenders.add('${f.path}:${i + 1}');
        }
      }
    }
    expect(offenders, isEmpty,
        reason: 'interstitial loads at its break, app-open primes on '
            'backgrounding; startup preload inflates requests: $offenders');
  });

  test('fullscreen loads are single-flight with no reload on dismiss', () {
    final s = read('lib/core/monetize/fullscreen_ads.dart');
    expect(s.contains('_interstitialLoading'), isTrue);
    expect(s.contains('_appOpenLoading'), isTrue);
    expect(s.contains('primeAppOpen'), isTrue);
    // Dismiss/fail-to-show callbacks must not load the next ad.
    final dismissBlocks =
        RegExp(r'onAdDismissedFullScreenContent: \(ad\) \{[^}]*\}')
            .allMatches(s)
            .map((m) => m.group(0)!)
            .toList();
    expect(dismissBlocks, isNotEmpty);
    for (final block in dismissBlocks) {
      expect(block.contains('.load('), isFalse,
          reason: 'reload-after-dismiss inflates requests: $block');
      expect(block.contains('primeAppOpen('), isFalse, reason: block);
    }
  });

  test('rewarded is tap-only and single-flight', () {
    final s = read('lib/core/monetize/rewarded_ad.dart');
    expect(s.contains('_inFlight'), isTrue,
        reason: 'a double tap must not issue two rewarded loads');
    for (final f in lib) {
      if (f.path.endsWith('rewarded_ad.dart')) continue;
      expect(f.readAsStringSync().contains('RewardedAd.load'), isFalse,
          reason: '${f.path} loads rewarded outside the tap path');
    }
  });

  test('native loads near the viewport, once, no retry reset', () {
    final s = read('lib/core/monetize/native_ad_card.dart');
    expect(s.contains('_checkViewport'), isTrue,
        reason: 'plain ListViews build below-fold children at once; '
            'initState loading requests ads nobody scrolls to');
    expect(RegExp(r'_requested = false').allMatches(s).length, 1,
        reason: 'only the declaration may set it false; resetting after '
            'failure is a retry loop');
  });

  test('banner is adaptive, single-request, collapses on failure', () {
    final s = read('lib/core/monetize/ad_banner.dart');
    expect(s.contains('AnchoredAdaptiveBannerAdSize'), isTrue);
    expect(RegExp(r'_requested = false').allMatches(s).length, 1,
        reason: 'only the declaration may set it false; a failed banner '
            'must not re-request on the next notification');
    expect(s.contains('SizedBox.shrink'), isTrue);
  });

  test('test ad units stay proof-only, never in release', () {
    final s = read('lib/core/monetize/ad_config.dart');
    expect(s.contains("bool.fromEnvironment('ADMOB_PROOF') && !kReleaseMode"),
        isTrue);
    expect(s.contains('proofTestAds || !id.startsWith(testPublisher)'),
        isTrue);
  });

  test('ads init runs once', () {
    final s = read('lib/core/monetize/ads_init.dart');
    expect(s.contains('_starting ??='), isTrue,
        reason: 'UMP + SDK init must not re-run on a second start()');
  });
}
