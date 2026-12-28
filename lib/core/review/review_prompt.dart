import 'package:flutter/foundation.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/app_config.dart';

/// Rating: the settings button responds on every tap (official UI with
/// a short timeout, else the store page). Automatic ask only at a real
/// value moment, once per 90 days, 3 times ever, never at launch, no
/// incentives, no satisfaction gating. Owner rule 2026-12-18.
class ReviewPrompt {
  ReviewPrompt._();

  static const _lastKey = 'review_last_ask_ms';
  static const _countKey = 'review_ask_count';

  static Future<void> openStore() async {
    final uri = Uri.parse(AppConfig.playStoreUrl);
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      // Nothing else to try; never crash on a rating tap.
    }
  }

  /// Manual button: always responds.
  static Future<void> rateNow() async {
    try {
      final review = InAppReview.instance;
      final available =
          await review.isAvailable().timeout(const Duration(seconds: 3));
      if (available) {
        await review.requestReview().timeout(const Duration(seconds: 3));
        return;
      }
    } catch (e) {
      debugPrint('ReviewPrompt: official UI failed $e');
    }
    await openStore();
  }

  /// Automatic ask after a real value moment (saved log, finished
  /// kick count, completed week reading). Silent on any failure.
  static Future<void> maybeAskAfterValue() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final count = prefs.getInt(_countKey) ?? 0;
      if (count >= 3) return;
      final last = prefs.getInt(_lastKey) ?? 0;
      final now = DateTime.now().millisecondsSinceEpoch;
      if (now - last < const Duration(days: 90).inMilliseconds) return;
      final review = InAppReview.instance;
      final available =
          await review.isAvailable().timeout(const Duration(seconds: 3));
      if (!available) return;
      await prefs.setInt(_lastKey, now);
      await prefs.setInt(_countKey, count + 1);
      await review.requestReview().timeout(const Duration(seconds: 3));
    } catch (e) {
      debugPrint('ReviewPrompt: auto ask skipped $e');
    }
  }
}
