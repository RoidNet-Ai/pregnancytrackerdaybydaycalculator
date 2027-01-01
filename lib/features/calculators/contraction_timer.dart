import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import 'calc_common.dart';
import '../../core/art/figures.dart';
import '../../core/art/motion.dart';
import '../../core/clock.dart';

/// The route constant the landing screen wires.
const String contractionTimerRoute = '/calculators/contraction-timer';

/// One contraction: when it started and when it stopped.
class Contraction {
  const Contraction({required this.start, required this.end});

  final DateTime start;
  final DateTime end;

  Duration get length => end.difference(start);

  List<int> encode() => [start.millisecondsSinceEpoch, end.millisecondsSinceEpoch];

  static Contraction? decode(Object? raw) {
    if (raw is! List || raw.length != 2) return null;
    final start = raw[0];
    final end = raw[1];
    if (start is! int || end is! int) return null;
    if (end < start) return null;
    return Contraction(
      start: DateTime.fromMillisecondsSinceEpoch(start),
      end: DateTime.fromMillisecondsSinceEpoch(end),
    );
  }
}

/// The contractions timed so far, oldest first, and the arithmetic over them.
///
/// Two numbers are read off this: how long each contraction lasts, and how far
/// apart they are. "Apart" is start to start, because that is how the guidance
/// counts it - five minutes apart means five minutes between one contraction
/// starting and the next one starting, not the rest between them.
class ContractionLog {
  const ContractionLog(this.items);

  final List<Contraction> items;

  /// The window the screen reports on. An hour, because an hour is what the
  /// guidance asks about.
  static const Duration window = Duration(minutes: 60);

  /// The contractions that started within the last hour, oldest first.
  ///
  /// The window is measured on the start, not the end: a contraction that began
  /// 59 minutes ago belongs to the last hour even though it finished later.
  List<Contraction> inLastHour(DateTime now) {
    final from = now.subtract(window);
    return items
        .where((c) => !c.start.isBefore(from) && !c.start.isAfter(now))
        .toList();
  }

  /// How far this contraction started after the one before it, or null for the
  /// first of the log.
  Duration? apartBefore(int index) {
    if (index <= 0 || index >= items.length) return null;
    return items[index].start.difference(items[index - 1].start);
  }

  /// The mean length of the contractions in the last hour.
  Duration? averageLength(DateTime now) {
    final recent = inLastHour(now);
    if (recent.isEmpty) return null;
    final total = recent.fold<int>(0, (sum, c) => sum + c.length.inSeconds);
    return Duration(seconds: (total / recent.length).round());
  }

  /// The mean gap between one contraction starting and the next starting, over
  /// the last hour. Null until there are two to compare.
  Duration? averageApart(DateTime now) {
    final recent = inLastHour(now);
    if (recent.length < 2) return null;
    final span = recent.last.start.difference(recent.first.start).inSeconds;
    return Duration(seconds: (span / (recent.length - 1)).round());
  }
}

/// Times a contraction, logs it, and shows the last hour.
///
/// The log survives the app being closed: a person timing contractions is not
/// going to keep one screen open for an hour, and a timer that forgets is worse
/// than a stopwatch. The guidance it shows is the NHS's own wording, and it is
/// guidance rather than a diagnosis - the screen says so in the same card.
class ContractionTimerPage extends StatefulWidget {
  const ContractionTimerPage({super.key, required this.state});

  final AppState state;

  static const String logKey = 'calc_contractions';

  @override
  State<ContractionTimerPage> createState() => _ContractionTimerPageState();
}

class _ContractionTimerPageState extends State<ContractionTimerPage> {
  List<Contraction> _items = [];
  DateTime? _running;
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    final raw = widget.state.flag(ContractionTimerPage.logKey);
    if (raw != null && raw.isNotEmpty) {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        _items = decoded
            .map(Contraction.decode)
            .whereType<Contraction>()
            .toList()
          ..sort((a, b) => a.start.compareTo(b.start));
      }
    }
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  Future<void> _persist() async {
    await widget.state.setFlag(
      ContractionTimerPage.logKey,
      jsonEncode(_items.map((c) => c.encode()).toList()),
    );
  }

  void _start() {
    setState(() => _running = appNow());
    _ticker?.cancel();
    // The length is on screen while it runs, so it has to move without a tap.
    // A second is the unit that matters here: a contraction is timed to the
    // minute and read to the second.
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && _running != null) setState(() {});
    });
  }

  Future<void> _stop() async {
    final started = _running;
    if (started == null) return;
    _ticker?.cancel();
    final contraction = Contraction(start: started, end: appNow());
    setState(() {
      _items = [..._items, contraction]..sort((a, b) => a.start.compareTo(b.start));
      _running = null;
    });
    await _persist();
  }

  Future<void> _clear() async {
    final lang = widget.state.lang;
    final sure = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(ct('ct_clear_confirm', lang)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(t('cancel', lang)),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(ct('ct_clear', lang)),
          ),
        ],
      ),
    );
    if (sure != true) return;
    setState(() => _items = []);
    await _persist();
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final theme = Theme.of(context);
    final now = appNow();
    final log = ContractionLog(_items);
    final recent = log.inLastHour(now);
    final averageLength = log.averageLength(now);
    final averageApart = log.averageApart(now);
    final running = _running;

    return CalcScaffold(
      title: ct('calc_contraction_title', lang),
      children: [
        // Drawn, and it moves: the thing this screen is about.
        SizedBox(
          height: 124,
          child: DrawnArt(
            period: const Duration(seconds: 6),
            build: (t) => KickFigure(
              t: t,
              primary: theme.colorScheme.primary,
              feel: theme.colorScheme.secondary,
              surface: theme.colorScheme.surface,
            ),
          ),
        ),
        const SizedBox(height: gapM),

        CalcCard(
          children: [
            if (running == null)
              FilledButton(
                onPressed: _start,
                child: Text(ct('ct_start', lang)),
              )
            else ...[
              CalcFact(
                label: ct('ct_running', lang),
                value: durationLabel(now.difference(running), lang),
                tone: theme.colorScheme.primary,
              ),
              FilledButton(
                onPressed: _stop,
                child: Text(ct('ct_stop', lang)),
              ),
            ],
          ],
        ),
        const SizedBox(height: gapM),
        CalcCard(
          title: ct('ct_last_hour', lang),
          children: [
            if (recent.isEmpty)
              Text(ct('ct_empty', lang), style: theme.textTheme.bodyMedium)
            else ...[
              _headerRow(lang, theme),
              for (var i = 0; i < recent.length; i++)
                _row(recent[i], log, lang, theme),
              const Divider(height: 24),
              CalcFact(
                label: ct('ct_count', lang),
                value: lat(recent.length),
              ),
              CalcFact(
                label: ct('ct_avg_length', lang),
                value: averageLength == null
                    ? ct('ct_none', lang)
                    : durationLabel(averageLength, lang),
              ),
              CalcFact(
                label: ct('ct_avg_apart', lang),
                value: averageApart == null
                    ? ct('ct_none', lang)
                    : durationLabel(averageApart, lang),
              ),
              Text(
                ct('ct_apart_note', lang),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: gapM),
        CalcCard(
          title: ct('ct_rule_title', lang),
          children: [
            Text(ct('ct_rule_511', lang), style: theme.textTheme.bodyMedium),
            CalcSourceLine(source: fiveOneOneSource, lang: lang),
            Text(
              ct('ct_not_diagnosis', lang),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: gapM),
        // The urgent part is its own block, with the alert tint and the dot
        // every red flag in this app carries: the one thing on the screen that
        // cannot wait is found by colour rather than by reading.
        TintBlock(
          label: ct('ct_urgent_title', lang),
          accent: theme.colorScheme.error,
          tint: theme.colorScheme.error.withValues(alpha: 0.06),
          mark: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(ct('ct_rule_nhs', lang),
                  style: theme.textTheme.bodyMedium),
              const SizedBox(height: gapS),
              Text(ct('ct_urgent', lang), style: theme.textTheme.bodyMedium),
              const SizedBox(height: gapS),
              CalcSourceLine(source: labourSource, lang: lang),
            ],
          ),
        ),
        if (_items.isNotEmpty) ...[
          const SizedBox(height: gapM),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton(
              onPressed: _clear,
              child: Text(ct('ct_clear', lang)),
            ),
          ),
        ],
      ],
    );
  }

  Widget _headerRow(String lang, ThemeData theme) {
    final style = theme.textTheme.bodySmall?.copyWith(
      fontWeight: FontWeight.w700,
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Expanded(child: Text(ct('ct_start_time', lang), style: style)),
          Expanded(child: Text(ct('ct_length', lang), style: style)),
          Expanded(child: Text(ct('ct_apart', lang), style: style)),
        ],
      ),
    );
  }

  Widget _row(
    Contraction contraction,
    ContractionLog log,
    String lang,
    ThemeData theme,
  ) {
    final index = log.items.indexOf(contraction);
    final apart = log.apartBefore(index);
    final clock =
        '${lat(contraction.start.hour.toString().padLeft(2, '0'))}:${lat(contraction.start.minute.toString().padLeft(2, '0'))}';
    final style = theme.textTheme.bodySmall;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(ltrRun(clock), style: style)),
          Expanded(
            child: Text(durationLabel(contraction.length, lang), style: style),
          ),
          Expanded(
            child: Text(
              apart == null ? ct('ct_first', lang) : durationLabel(apart, lang),
              style: style,
            ),
          ),
        ],
      ),
    );
  }
}
