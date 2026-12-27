import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/clock.dart';
import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/monetize/billing.dart';
import '../../core/monetize/paywall.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/record_table.dart';
import '../../data/app_spec.dart';

/// The appointment sheet: the record gathered into one page a person can hand
/// over or read out in a consultation.
///
/// It is what Pro adds, next to taking the ads away. The free app keeps every
/// entry, every guide page and the text summary; this page composes the same
/// record for the ten minutes in the room, which the free app does not do.
class ClinicSheetPage extends StatefulWidget {
  const ClinicSheetPage({super.key, required this.state});
  final AppState state;

  @override
  State<ClinicSheetPage> createState() => _ClinicSheetPageState();
}

class _ClinicSheetPageState extends State<ClinicSheetPage> {
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (!mounted) return;
    setState(() => _loading = false);
  }

  List<String> _lines(String lang) {
    final state = widget.state;
    final entries = state.entries;
    final lines = <String>[
      spec.name(lang),
      spec.sheetIntro(lang),
      '',
      '${t('sheet_prepared', lang)}: ${readableDate(appNow(), lang)}',
      '${t('entries', lang)}: ${lat(entries.length)}',
    ];
    if (spec.stepCount > 0) {
      lines.add('${t('your_progress', lang)}: '
          '${lat(state.doneSteps.length)} ${t('of_word', lang)} ${lat(spec.stepCount)}');
    }

    if (entries.isNotEmpty) {
      lines
        ..add('')
        ..add(t('sheet_record', lang))
        ..addAll(recordTableLines(entries, lang));
    }
    if (spec.redFlags.isNotEmpty) {
      lines
        ..add('')
        ..add(t('sheet_ask', lang));
      for (final flag in spec.redFlags.take(3)) {
        lines.add('- ${flag.title(lang)}');
      }
    }
    lines
      ..add('')
      ..add(spec.disclaimer(lang))
      ..add('RoidNet · roidnet.com');
    return lines;
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(t('sheet_title', lang))),
      body: AnimatedBuilder(
        animation: Billing.isPro,
        builder: (context, _) {
          if (!Billing.isPro.value) {
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t('sheet_locked_title', lang),
                            style: theme.textTheme.titleMedium),
                        const SizedBox(height: 8),
                        Text(t('sheet_locked_body', lang),
                            style: const TextStyle(height: 1.5)),
                        const SizedBox(height: 10),
                        Text(spec.proHeadline(lang),
                            style: theme.textTheme.bodySmall),
                        const SizedBox(height: 14),
                        FilledButton(
                          onPressed: () => showPaywall(context, lang: lang),
                          child: Text(t('pro_open', lang)),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }
          if (_loading) {
            return const Center(child: CircularProgressIndicator());
          }
          final lines = _lines(lang);
          return ListView(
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
                        '${t('sheet_prepared', lang)} ${readableDate(appNow(), lang)}',
                        style: theme.textTheme.bodySmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${lat(widget.state.entries.length)} ${t('entries', lang)}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (widget.state.entries.isEmpty)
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
                RecordTable(entries: widget.state.entries, lang: lang),
              const SizedBox(height: 12),
              FilledButton.tonalIcon(
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: lines.join('\n')));
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(t('saved', lang))));
                },
                icon: const Icon(Icons.copy_all_outlined),
                label: Text(t('share_report', lang)),
              ),
            ],
          );
        },
      ),
    );
  }
}
