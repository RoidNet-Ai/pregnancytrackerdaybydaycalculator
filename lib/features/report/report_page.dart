import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/record_table.dart';
import '../../data/app_spec.dart';
import '../../core/clock.dart';

/// The record as a page for an appointment: the days as rows, the measures as
/// columns, and the average on the last line.
///
/// This screen used to be one block of stored text with every value joined by
/// " | " on the same line as its date, which read as debug output and gave the
/// page no structure at all: there was nowhere honest to end a frame on it.
class ReportPage extends StatelessWidget {
  const ReportPage({super.key, required this.state, this.preparedAt});

  final AppState state;

  /// The instant this page says it was prepared at. Null in normal use, where
  /// it is now; the capture harness passes one fixed instant so the frame the
  /// store uploads does not carry the day it was rendered. Pinning the whole
  /// app's clock instead would turn a still frame into one that ticks.
  final DateTime? preparedAt;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final theme = Theme.of(context);
    final entries = state.entries;
    final prepared = preparedAt ?? appNow();
    return Scaffold(
      appBar: AppBar(title: Text(spec.reportTitle(lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(spec.name(lang), style: theme.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    lang == 'ar'
                        ? 'أُعدّ في ${readableDate(prepared, lang)}'
                        : 'Prepared ${readableDate(prepared, lang)}',
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  // The span, not "the last weeks": the table lists every entry
                  // it holds, so the header should say which days those are.
                  Text(
                    _span(lang),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (entries.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  lang == 'ar'
                      ? 'لا تسجيلات بعد. سجّلي يوماً من شاشة السجل وسيظهر هنا كصف في الجدول.'
                      : 'Nothing recorded yet. Log a day from the log screen and it appears here as a row in the table.',
                  style: const TextStyle(height: 1.5),
                ),
              ),
            )
          else
            RecordTable(entries: entries, lang: lang),
          const SizedBox(height: 12),
          Text(spec.disclaimer(lang), style: theme.textTheme.bodySmall),
          const SizedBox(height: 12),
          FilledButton.tonalIcon(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: reportLines(lang).join('\n')));
              if (!context.mounted) return;
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(t('saved', lang))));
            },
            icon: const Icon(Icons.copy_all_outlined),
            label: Text(t('share_report', lang)),
          ),
        ],
      ),
    );
  }

  /// "3 entries · 5 Dec to 19 Dec", and a single day where there is one. An
  /// empty report says nothing about a span it does not have.
  String _span(String lang) {
    final entries = state.entries;
    final count = '${lat(entries.length)} ${t('entries', lang)}';
    if (entries.isEmpty) return count;
    final newest = shortDate(entries.first.date, lang);
    final oldest = shortDate(entries.last.date, lang);
    if (newest == oldest) return '$count · $newest';
    return lang == 'ar'
        ? '$count · من $oldest إلى $newest'
        : '$count · $oldest to $newest';
  }

  /// The same page as text, for pasting into a message to a midwife.
  List<String> reportLines(String lang) {
    final entries = state.entries;
    final prepared = preparedAt ?? appNow();
    final lines = <String>[
      spec.name(lang),
      spec.reportTitle(lang),
      '${t('sheet_prepared', lang)}: ${readableDate(prepared, lang)}',
      '${t('entries', lang)}: ${lat(entries.length)}',
    ];
    if (entries.isNotEmpty) {
      lines
        ..add('')
        ..addAll(recordTableLines(entries, lang));
    }
    lines
      ..add('')
      ..add(spec.disclaimer(lang))
      ..add('RoidNet · roidnet.com');
    return lines;
  }
}
