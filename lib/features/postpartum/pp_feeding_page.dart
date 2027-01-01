/// The feeding log: what was fed, when, from which side, and what the last
/// twenty-four hours add up to.
library;

import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import 'postpartum_strings.dart';
import 'pp_feeding.dart';
import 'pp_widgets.dart';
import '../../core/clock.dart';

class PpFeedingPage extends StatefulWidget {
  const PpFeedingPage({super.key, required this.state});

  final AppState state;

  @override
  State<PpFeedingPage> createState() => _PpFeedingPageState();
}

class _PpFeedingPageState extends State<PpFeedingPage> {
  final PpFeedStore _store = PpFeedStore();
  List<PpFeed> _feeds = [];
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final feeds = await _store.load();
    if (!mounted) return;
    setState(() {
      _feeds = feeds;
      _loaded = true;
    });
  }

  Future<void> _add(PpFeed feed) async {
    final next = [feed, ..._feeds];
    await _store.save(next);
    if (!mounted) return;
    setState(() => _feeds = next);
  }

  Future<void> _delete(PpFeed feed) async {
    final next = _feeds.where((f) => f.id != feed.id).toList();
    await _store.save(next);
    if (!mounted) return;
    setState(() => _feeds = next);
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final theme = Theme.of(context);
    final now = appNow();
    final summary = ppSummariseFeeds(_feeds, now);
    final last24 = _feeds
        .where((f) => !f.at.isAfter(now) && f.at.isAfter(now.subtract(const Duration(hours: 24))))
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(pp('feeding', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
        children: [
          FilledButton.tonalIcon(
            onPressed: () => _openSheet(lang),
            icon: const Icon(Icons.add),
            label: Text(pp('log_feed', lang)),
          ),
          SectionLabel(pp('last_24h', lang)),
          PpBox(
            child: Column(
              children: [
                _stat(pp('feeds_count', lang), lat(summary.count), theme),
                const Divider(height: 20),
                _stat(pp('total_time', lang), ppMinutes(summary.totalMinutes, lang), theme),
                const Divider(height: 20),
                _stat(
                  pp('longest_gap', lang),
                  summary.longestGap == null
                      ? pp('no_gap', lang)
                      : ppMinutes(summary.longestGap!.inMinutes, lang),
                  theme,
                ),
                const Divider(height: 20),
                _stat(pp('last_side', lang), _sideLabel(summary.lastSide, lang), theme),
                if (summary.lastAt != null) ...[
                  const Divider(height: 20),
                  _stat(pp('last_feed_was', lang),
                      '${readableDate(summary.lastAt!, lang)} · ${lat(summary.lastAt!.hour.toString().padLeft(2, '0'))}:${lat(summary.lastAt!.minute.toString().padLeft(2, '0'))}',
                      theme),
                ],
              ],
            ),
          ),
          if (!_loaded)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: gapM),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (last24.isEmpty)
            PpBox(child: Text(pp('no_feeds', lang), style: theme.textTheme.bodyLarge))
          else
            for (final feed in last24) _row(feed, lang, theme),
          const SizedBox(height: gapS),
          Text(pp('nothing_logged_note', lang), style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }

  Widget _stat(String label, String value, ThemeData theme) => Row(
        children: [
          Expanded(
            child: Text(label,
                style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    )),
          ),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      );

  Widget _row(PpFeed feed, String lang, ThemeData theme) {
    final time =
        '${lat(feed.at.hour.toString().padLeft(2, '0'))}:${lat(feed.at.minute.toString().padLeft(2, '0'))}';
    return PpBox(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${readableDate(feed.at, lang)} · $time',
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(
                  '${_kindLabel(feed.kind, lang)} · ${_sideLabel(feed.side, lang)} · ${ppMinutes(feed.minutes, lang)}',
                  style: theme.textTheme.bodySmall,
                ),
                if (feed.note.trim().isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(feed.note.trim(), style: theme.textTheme.bodySmall),
                ],
              ],
            ),
          ),
          TextButton(
            onPressed: () => _delete(feed),
            child: Text(pp('delete_feed', lang)),
          ),
        ],
      ),
    );
  }

  String _kindLabel(PpFeedKind kind, String lang) {
    switch (kind) {
      case PpFeedKind.breast:
        return pp('kind_breast', lang);
      case PpFeedKind.bottle:
        return pp('kind_bottle', lang);
      case PpFeedKind.expressed:
        return pp('kind_expressed', lang);
      case PpFeedKind.mixed:
        return pp('kind_mixed', lang);
    }
  }

  String _sideLabel(PpSide? side, String lang) {
    switch (side) {
      case PpSide.left:
        return pp('side_left', lang);
      case PpSide.right:
        return pp('side_right', lang);
      case PpSide.both:
        return pp('side_both', lang);
      case PpSide.none:
      case null:
        return pp('side_none', lang);
    }
  }

  Future<void> _openSheet(String lang) async {
    var kind = PpFeedKind.breast;
    var side = PpSide.left;
    var minutes = 15;
    var note = '';
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheet) {
            final theme = Theme.of(context);
            return Padding(
              padding: EdgeInsets.fromLTRB(
                  20, 20, 20, MediaQuery.of(context).viewInsets.bottom + 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(pp('log_feed', lang),
                      style: theme.textTheme.titleLarge),
                  const SizedBox(height: gapS),
                  Text(pp('feed_kind', lang), style: theme.textTheme.bodySmall),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final k in PpFeedKind.values)
                        ChoiceChip(
                          label: Text(_kindLabel(k, lang)),
                          selected: kind == k,
                          onSelected: (_) => setSheet(() => kind = k),
                        ),
                    ],
                  ),
                  const SizedBox(height: gapS),
                  Text(pp('side', lang), style: theme.textTheme.bodySmall),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final s in PpSide.values)
                        ChoiceChip(
                          label: Text(_sideLabel(s, lang)),
                          selected: side == s,
                          onSelected: (_) => setSheet(() => side = s),
                        ),
                    ],
                  ),
                  const SizedBox(height: gapS),
                  Row(
                    children: [
                      Expanded(
                        child: Text('${pp('duration_min', lang)}: ${lat(minutes)}',
                            style: theme.textTheme.bodyLarge),
                      ),
                      IconButton(
                        onPressed: () => setSheet(() => minutes = (minutes - 5).clamp(0, 120)),
                        icon: const Icon(Icons.remove),
                      ),
                      IconButton(
                        onPressed: () => setSheet(() => minutes = (minutes + 5).clamp(0, 120)),
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                  TextField(
                    decoration: InputDecoration(labelText: pp('note', lang)),
                    onChanged: (value) => note = value,
                  ),
                  const SizedBox(height: gapM),
                  FilledButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    child: Text(t('save', lang)),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
    if (saved == true) {
      await _add(PpFeed(
        id: '${appNow().microsecondsSinceEpoch}',
        at: appNow(),
        kind: kind,
        side: kind == PpFeedKind.bottle ? PpSide.none : side,
        minutes: minutes,
        note: note,
      ));
    }
  }
}
