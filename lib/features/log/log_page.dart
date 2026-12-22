import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import '../../spec.dart';

class LogPage extends StatefulWidget {
  const LogPage({super.key, required this.state});
  final AppState state;

  @override
  State<LogPage> createState() => _LogPageState();
}

class _LogPageState extends State<LogPage> {
  late final Map<String, Object?> _values = {
    for (final field in spec.logFields)
      field.key: field.kind == FieldKind.choice
          ? (field.choices.isEmpty ? '' : field.choices.first.value)
          : field.kind == FieldKind.text
              ? ''
              : field.min,
  };
  final TextEditingController _note = TextEditingController();

  /// The form is behind a button until it is wanted. It used to sit open at the
  /// top of the screen at full height, so the history - the reason the screen
  /// exists - started below the fold, and a person opening the log at three in
  /// the morning to check yesterday's reading had to scroll past a blank form
  /// to find it.
  bool _adding = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final entry = LogEntry(
      date: DateTime.now(),
      values: Map<String, Object?>.from(_values),
      note: _note.text.trim(),
    );
    await widget.state.addEntry(entry);
    if (!mounted) return;
    setState(() {
      for (final field in spec.logFields) {
        _values[field.key] = field.kind == FieldKind.choice
            ? (field.choices.isEmpty ? '' : field.choices.first.value)
            : field.kind == FieldKind.text
                ? ''
                : field.min;
      }
      _note.clear();
      _adding = false;
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(t('saved', widget.state.lang))));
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
          if (!_adding)
            FilledButton.tonalIcon(
              onPressed: () => setState(() => _adding = true),
              icon: const Icon(Icons.add),
              label: Text(t('add_entry', lang)),
            ),
          if (_adding)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t('add_entry', lang),
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 12),
                  for (final field in spec.logFields) ...[
                    _FieldInput(
                      field: field,
                      lang: lang,
                      value: _values[field.key],
                      onChanged: (value) => setState(() => _values[field.key] = value),
                    ),
                    const SizedBox(height: 14),
                  ],
                  TextField(
                    controller: _note,
                    minLines: 2,
                    maxLines: 4,
                    decoration: InputDecoration(
                      labelText: '${t('notes', lang)} (${t('optional', lang)})',
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      FilledButton(
                        onPressed: _save,
                        child: Text(t('save', lang)),
                      ),
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: () => setState(() => _adding = false),
                        child: Text(t('cancel', lang)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 4),
          // The page title is already "السجل" in Arabic; a section heading
          // with the same word puts it twice on one screen. English can say
          // "Log" and "History" and Arabic cannot, so the heading takes its
          // own word rather than repeating the title.
          SectionLabel(t('log_history', lang)),
          if (entries.isEmpty) EmptyNote(t('no_entries', lang)),
          for (var i = 0; i < entries.length; i++)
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

class _FieldInput extends StatelessWidget {
  const _FieldInput({
    required this.field,
    required this.lang,
    required this.value,
    required this.onChanged,
  });

  final LogField field;
  final String lang;
  final Object? value;
  final ValueChanged<Object?> onChanged;

  @override
  Widget build(BuildContext context) {
    switch (field.kind) {
      case FieldKind.scale:
        final current = (value as num?)?.toInt() ?? field.min;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(field.label(lang))),
                Pill(lat(current)),
              ],
            ),
            Slider(
              value: current.toDouble(),
              min: field.min.toDouble(),
              max: field.max.toDouble(),
              divisions: field.max - field.min,
              label: lat(current),
              onChanged: (v) => onChanged(v.round()),
            ),
          ],
        );
      case FieldKind.number:
        return TextFormField(
          initialValue: lat((value as num?)?.toInt() ?? field.min),
          keyboardType: TextInputType.number,
          decoration: InputDecoration(labelText: field.label(lang)),
          onChanged: (text) {
            final parsed = int.tryParse(text.replaceAll(RegExp(r'[^0-9]'), ''));
            onChanged(parsed ?? field.min);
          },
        );
      case FieldKind.text:
        return TextFormField(
          initialValue: value?.toString() ?? '',
          decoration: InputDecoration(labelText: field.label(lang)),
          onChanged: onChanged,
        );
      case FieldKind.choice:
        final current = field.choices.any((c) => c.value == value)
            ? value
            : (field.choices.isEmpty ? null : field.choices.first.value);
        return DropdownButtonFormField<String>(
          // Without this the dropdown's own row cannot shrink: at 320 dp with
          // the system text at 1.3 the label plus the arrow overflowed the
          // field and drew the overflow stripes over the form.
          isExpanded: true,
          initialValue: current as String?,
          decoration: InputDecoration(labelText: field.label(lang)),
          items: [
            for (final choice in field.choices)
              DropdownMenuItem(value: choice.value, child: Text(choice.label(lang))),
          ],
          onChanged: onChanged,
        );
    }
  }
}
