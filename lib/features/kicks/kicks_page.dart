import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/art/kick_trail.dart';
import '../../core/l10n/strings.dart';
import '../../core/monetize/billing.dart';
import '../../core/monetize/paywall.dart';
import '../../core/state/app_state.dart';

/// Ten movements in one sitting, which is how the app that came before this one
/// counted them and how a kick count is done.
///
/// The count is free and always will be: a counter is not a thing to charge for
/// and a person who is worried about her baby's movements is the last person to
/// put a wall in front of. The history of past sessions is the paid extra, and
/// it sits behind the same one-time purchase as the rest of Pro.
class KicksPage extends StatefulWidget {
  const KicksPage({super.key, required this.state});

  final AppState state;

  /// The target the counter counts to.
  static const int target = 10;

  @override
  State<KicksPage> createState() => _KicksPageState();
}

class _KicksPageState extends State<KicksPage> {
  /// The times of today's recorded sessions, oldest first. The page already
  /// keeps these; nothing new is stored for the trail.
  List<DateTime> get _todayKicks {
    final now = DateTime.now();
    final today = <DateTime>[];
    for (final session in widget.state.kickSessions) {
      final at = session.endedAt;
      if (at.year == now.year && at.month == now.month && at.day == now.day) {
        today.add(at);
      }
    }
    today.sort();
    return today;
  }

  int _count = 0;
  DateTime? _startedAt;
  Timer? _ticker;

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  void _start() {
    setState(() {
      _count = 1;
      _startedAt = DateTime.now();
    });
    // The elapsed minutes are on screen, so they have to move without a tap.
    // Twenty seconds is often enough to look live and cheap enough to leave on.
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 20), (_) {
      if (mounted && _startedAt != null) setState(() {});
    });
  }

  Future<void> _tap() async {
    final started = _startedAt;
    if (started == null) return;
    final next = _count + 1;
    if (next < KicksPage.target) {
      setState(() => _count = next);
      return;
    }
    final minutes = DateTime.now().difference(started).inMinutes.clamp(1, 999);
    await widget.state.addKickSession(
      KickSession(endedAt: DateTime.now(), minutes: minutes),
    );
    _ticker?.cancel();
    if (!mounted) return;
    setState(() {
      _count = 0;
      _startedAt = null;
    });
  }

  void _cancel() {
    _ticker?.cancel();
    setState(() {
      _count = 0;
      _startedAt = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final active = _startedAt != null;
    final elapsed = active ? DateTime.now().difference(_startedAt!).inMinutes : 0;
    return Scaffold(
      appBar: AppBar(title: Text(t('kick_title', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          Card(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t('kick_how', lang)),
                  const SizedBox(height: 8),
                  Text(t('kick_note', lang),
                      style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Center(
            child: Text(
              ltrRun('${lat(_count)} / ${lat(KicksPage.target)}'),
              style: Theme.of(context).textTheme.displaySmall,
            ),
          ),
          if (active)
            Center(
              child: Text(
                '${lat(elapsed)} ${t('kick_minutes', lang)} ${t('kick_elapsed', lang)}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          const SizedBox(height: 12),
          // Her day, drawn from the sessions she has already recorded: one tick
          // per session at the minute it ended, on one line of time. With one
          // session or none there is no line to draw, so the widget says the
          // count instead of inventing a second end.
          SizedBox(
            height: 72,
            child: KickTrail(
              kicks: _todayKicks,
              rtl: lang == 'ar',
              emptyLabel: t('kick_trail_one', lang),
              semanticsLabel: t('kick_trail_label', lang),
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: active
                ? FilledButton(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(180, 180),
                      shape: const CircleBorder(),
                    ),
                    onPressed: _tap,
                    child: Text(t('kick_tap', lang),
                        style: const TextStyle(fontSize: 24)),
                  )
                : FilledButton.icon(
                    onPressed: _start,
                    icon: const Icon(Icons.play_arrow),
                    label: Text(t('kick_start', lang)),
                  ),
          ),
          if (active)
            Center(
              child: TextButton(
                onPressed: _cancel,
                child: Text(t('kick_cancel', lang)),
              ),
            ),
          const SizedBox(height: 28),
          Text(t('kick_history', lang),
              style: Theme.of(context).textTheme.titleMedium),
          ValueListenableBuilder<bool>(
            valueListenable: Billing.isPro,
            builder: (context, pro, _) {
              if (!pro) {
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.lock_outline),
                  title: Text(t('kick_history_pro', lang)),
                  onTap: () => showPaywall(context, lang: lang),
                );
              }
              final sessions = widget.state.kickSessions;
              if (sessions.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(t('kick_empty', lang),
                      style: Theme.of(context).textTheme.bodySmall),
                );
              }
              return Column(
                children: [
                  for (final session in sessions)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.check_circle_outline),
                      title: Text(readableDate(session.endedAt, lang)),
                      subtitle: Text(
                          '${lat(KicksPage.target)} / ${lat(session.minutes)} ${t('kick_minutes', lang)}'),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
