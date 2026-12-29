import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/review/review_prompt.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/widgets.dart';
import '../report/report_page.dart';
import 'log_steps_page.dart';
import '../../data/app_spec.dart';
import '../../spec.dart';

class LogPage extends StatefulWidget {
  const LogPage({super.key, required this.state});
  final AppState state;

  @override
  State<LogPage> createState() => _LogPageState();
}

class _LogPageState extends State<LogPage> {
  /// One question per screen: the entry is its own page now, so this screen is
  /// the history with a button on top of it. The eight controls that used to
  /// unfold here were the same eight questions, asked all at once in a column.
  Future<void> _openSteps() async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => LogStepsPage(state: widget.state)),
    );
    if (saved == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(t('saved', widget.state.lang))),
      );
      await ReviewPrompt.maybeAskAfterValue();
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final entries = widget.state.entries;
    return Scaffold(
      appBar: AppBar(title: Text(t('log', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          FilledButton.icon(
            onPressed: _openSteps,
            icon: const Icon(Icons.add),
            label: Text(t('add_entry', lang)),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(56),
              textStyle:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            t('log_hint', lang),
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 12),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              leading: const Icon(Icons.summarize_outlined, size: 28),
              title: Text(spec.reportTitle(lang),
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700)),
              trailing: Icon(
                  lang == 'ar' ? Icons.chevron_left : Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => ReportPage(state: widget.state)),
              ),
            ),
          ),
          // The explanation belongs here: this is where the sample entries are
          // shown as if they were hers, and where a person could believe they
          // were saved. The home screen carries one line and a way to clear them.
          if (widget.state.showExample) ...[
            const SizedBox(height: 8),
            Text(
              t('example_body', lang),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
          const SizedBox(height: 4),
          // The page title is already "السجل" in Arabic; a section heading
          // with the same word puts it twice on one screen. English can say
          // "Log" and "History" and Arabic cannot, so the heading takes its
          // own word rather than repeating the title.
          SectionLabel(t('log_history', lang)),
          if (entries.isEmpty) EmptyNote(t('no_entries', lang)),
          for (var i = 0; i < entries.length; i++) ...[
            if (i == 0 ||
                entries[i].date.year != entries[i - 1].date.year ||
                entries[i].date.month != entries[i - 1].date.month)
              SectionLabel(
                  '${lat(entries[i].date.month)}/${lat(entries[i].date.year)}'),
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 10, 8, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              readableDate(entries[i].date, lang),
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                          // A diary kept for nine months: Delete was a word on
                          // every row, in the same place, one mis-tap from
                          // losing a day.
                          PopupMenuButton<String>(
                            tooltip: lang == 'ar' ? 'خيارات' : 'Entry options',
                            icon: const Icon(Icons.more_vert),
                            onSelected: (_) => _delete(entries[i], i),
                            itemBuilder: (context) => [
                              PopupMenuItem<String>(
                                value: 'delete',
                                child: Text(t('delete', lang)),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      // The entry used to be one run-on line of seven fields
                      // separated by dots, wrapping over four lines: legible
                      // and not scannable. As a grid of label over value the
                      // eye can go straight to the weight.
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final width = (constraints.maxWidth - 12) / 2;
                          return Wrap(
                            spacing: 12,
                            runSpacing: 8,
                            children: [
                              for (final cell in _cells(entries[i], lang))
                                SizedBox(
                                  width: width,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        cell.key,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onSurfaceVariant,
                                            ),
                                      ),
                                      Text(cell.value,
                                          style: const TextStyle(height: 1.3)),
                                    ],
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                      if (entries[i].note.trim().isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(entries[i].note.trim(),
                            style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _delete(LogEntry entry, int index) async {
    final lang = widget.state.lang;
    await widget.state.removeEntry(index);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(lang == 'ar' ? 'حُذفت التسجيلة.' : 'Entry deleted.'),
        action: SnackBarAction(
          label: lang == 'ar' ? 'تراجع' : 'Undo',
          onPressed: () => widget.state.addEntry(entry),
        ),
      ),
    );
  }

  /// The entry as label and value pairs, one pair per field that was filled.
  /// The note is not a pair: it is a sentence and it sits under the grid.
  List<MapEntry<String, String>> _cells(LogEntry entry, String lang) {
    final cells = <MapEntry<String, String>>[];
    for (final field in spec.logFields) {
      final value = entry.values[field.key];
      if (value == null || value.toString().trim().isEmpty) continue;
      var text = value.toString();
      if (field.kind == FieldKind.choice) {
        for (final choice in field.choices) {
          if (choice.value == text) text = choice.label(lang);
        }
      }
      // A number with no scale on it teaches the reader nothing: "Sleep 6" is
      // only meaningful against the top of the slider it came from.
      // A scale reading names its top. The separator has to be a word in Arabic:
      // "6 / 10" with a spaced slash is a neutral between two numbers, so it takes
      // the paragraph direction and renders as "10 / 6".
      final shown = field.kind == FieldKind.scale
          ? (lang == 'ar'
              ? '${lat(text)} من ${lat(field.max)}'
              : '${lat(text)} / ${lat(field.max)}')
          : lat(text);
      cells.add(MapEntry(field.label(lang), shown));
    }
    return cells;
  }
}
