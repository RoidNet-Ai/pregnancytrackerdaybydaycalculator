import 'package:material_ui/material_ui.dart';

import '../../data/app_spec.dart';
import '../state/app_state.dart';
import '../../spec.dart';
import '../l10n/digits.dart';
import '../l10n/strings.dart';

/// The record as a table: one row per day, one column per measure, the note
/// under its own row, and the four-week average on the last line.
///
/// The report used to be the stored text run together - a date, then every
/// label and value joined with " | " on one line - which is not a page anyone
/// can hand to a midwife. It is the same data with the dates written out and
/// the numbers in columns that line up, so a change over four weeks can be
/// read down a column instead of parsed out of a sentence.
class RecordTable extends StatelessWidget {
  const RecordTable({super.key, required this.entries, required this.lang});

  final List<LogEntry> entries;
  final String lang;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final columns = recordColumns();
    final headerStyle =
        theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700);
    // The values sit at the same size as the headings: at 14 sp the seven
    // columns did not fit a 390 dp phone and the last one fell off the edge.
    final cellStyle = theme.textTheme.bodySmall ?? const TextStyle();

    // Column widths are measured from the strings they hold, not guessed in
    // pixels: Alexandria is a wide face, and a hardcoded width that fits
    // "Sleep" in one font breaks it into "Slee" and "p" in another. A column
    // is as wide as its widest cell, and the table scrolls sideways on a
    // narrow phone rather than breaking a word.
    final dateCells = <String>[
      lang == 'ar' ? 'التاريخ' : 'Date',
      for (final entry in entries) shortDate(entry.date, lang),
      t('average', lang),
    ];
    final dateWidth = _widthOf(context, dateCells, headerStyle, cellStyle);
    final cells = <LogField, List<String>>{
      for (final field in columns)
        field: <String>[
          recordHeading(field, lang),
          for (final entry in entries) recordEntryValue(field, entry, lang),
          _average(field),
        ],
    };
    final widths = <LogField, double>{
      for (final field in columns)
        field: _widthOf(context, cells[field]!, headerStyle, cellStyle),
    };
    final total = dateWidth +
        columns.fold<double>(0, (sum, field) => sum + widths[field]!);

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _cell(context, dateCells.first,
                      width: dateWidth, style: headerStyle),
                  for (final field in columns)
                    _cell(context, cells[field]!.first,
                        width: widths[field]!, style: headerStyle),
                ],
              ),
              Divider(height: 12, color: scheme.outlineVariant),
              for (var i = 0; i < entries.length; i++) ...[
                Row(
                  children: [
                    _cell(context, dateCells[i + 1],
                        width: dateWidth, style: cellStyle),
                    for (final field in columns)
                      _cell(context, cells[field]![i + 1],
                          width: widths[field]!, style: cellStyle),
                  ],
                ),
                if (entries[i].note.trim().isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 2, bottom: 4),
                    child: SizedBox(
                      width: total,
                      child: Text(
                        entries[i].note.trim(),
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ),
                Divider(
                  height: 10,
                  color: scheme.outlineVariant.withValues(alpha: 0.5),
                ),
              ],
              Row(
                children: [
                  _cell(context, dateCells.last,
                      width: dateWidth, style: headerStyle),
                  for (final field in columns)
                    _cell(context, cells[field]!.last,
                        width: widths[field]!, style: headerStyle),
                ],
              ),
            ],
          ),
        ),
        // The notes sit outside the horizontal scroller, so they wrap to the
        // card instead of running off the end of the table.
        // The note is the only place that says a reading is half a reading, so
        // it has to be drawn whenever there is one, including when nothing in
        // the window pairs and the average cell says so.
        if (columns.any((field) => field.key == 'bp') &&
            (_bpPairs().isNotEmpty ||
                _incompleteReadings(entries).isNotEmpty)) ...[
          const SizedBox(height: 8),
          Text(_bpNote(lang), style: theme.textTheme.bodySmall),
        ],
        if (columns.any((field) => field.kind == FieldKind.scale)) ...[
          const SizedBox(height: 4),
          Text(_scaleNote(columns, lang), style: theme.textTheme.bodySmall),
        ],
          ],
        ),
      ),
    );
  }

  /// The widest string in a column, measured with the style it is drawn in,
  /// plus the padding the cell adds.
  double _widthOf(
    BuildContext context,
    List<String> texts,
    TextStyle? headerStyle,
    TextStyle cellStyle,
  ) {
    var widest = 0.0;
    for (var i = 0; i < texts.length; i++) {
      final style = (i == 0 || i == texts.length - 1) ? headerStyle : cellStyle;
      final painter = TextPainter(
        text: TextSpan(text: texts[i], style: style),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.textScalerOf(context),
        maxLines: 1,
      )..layout();
      if (painter.width > widest) widest = painter.width;
    }
    return widest.ceilToDouble() + 5;
  }

  /// The mean of the numbers logged for a column, or nothing where the column
  /// is a choice: an average of "usual" would be a number that means nothing.
  String _average(LogField field) {
    if (field.kind == FieldKind.choice || field.kind == FieldKind.text) {
      return '';
    }
    if (field.key == 'bp') {
      // A blood pressure average is a pair before it is a column: averaging the
      // systolic over three days and the diastolic over two gives a number that
      // looks like a reading somebody took and is not one. Both sides are
      // averaged over the entries that carry both, and the note under the table
      // says how many that is.
      final pairs = _bpPairs();
      if (pairs.isEmpty) {
        // Nothing in the window pairs, so there is no blood pressure average to
        // show. A systolic mean in the same cell would be a blood pressure in
        // one state and something else in another, and the person reading it
        // has no way to tell which one they are looking at; the note under the
        // table already says how many readings are half a reading.
        return lang == 'ar' ? 'لا قراءة مزدوجة' : 'No paired reading';
      }
      return _withCount(
          '${_meanOf(pairs, 'bp')}/${_meanOf(pairs, 'bp_dia')}', pairs.length);
    }
    return _withCount(_mean(field.key), _countWith(field.key));
  }

  /// A mean over two rows printed beside a mean over five is a number with an
  /// invisible denominator. The count rides with the number, and a full column
  /// stays clean.
  String _withCount(String text, int count) {
    if (text.isEmpty || count >= entries.length) return text;
    return ltrRun('$text (${lat(count)})');
  }

  int _countWith(String key) =>
      entries.where((entry) => (entry.values[key] as num?) != null).length;

  List<LogEntry> _bpPairs() => entries.where((entry) {
        final sys = entry.values['bp'];
        final dia = entry.values['bp_dia'];
        return sys != null &&
            '$sys'.trim().isNotEmpty &&
            dia != null &&
            '$dia'.trim().isNotEmpty;
      }).toList();

  String _meanOf(List<LogEntry> subset, String key) {
    final numbers = subset
        .map((entry) => entry.values[key])
        .whereType<num>()
        .map((value) => value.toDouble())
        .toList();
    if (numbers.isEmpty) return '';
    return _fmt(numbers.reduce((a, b) => a + b) / numbers.length);
  }

  String _bpNote(String lang) {
    final incomplete = _incompleteReadings(entries).length;
    final parts = <String>[
      // The count rides in the average cell now, so the note carries only what
      // a cell cannot say: that some readings are half a reading.
      if (incomplete == 1)
        lang == 'ar'
            ? 'قراءة واحدة فيها الرقم الانقباضي فقط، دون الانبساطي'
            : 'One reading has the systolic only, with no diastolic recorded'
      else if (incomplete > 1)
        lang == 'ar'
            ? '${lat(incomplete)} قراءات فيها الرقم الانقباضي فقط، دون الانبساطي'
            : '${lat(incomplete)} readings have the systolic only, with no diastolic recorded',
    ];
    return parts.join('\n');
  }

  /// The sentence names the columns that are scales, so it cannot be read as
  /// covering the weight in kilograms or the blood pressure in millimetres of
  /// mercury beside them.
  String _scaleNote(List<LogField> columns, String lang) {
    final scaled =
        columns.where((field) => field.kind == FieldKind.scale).toList();
    if (scaled.isEmpty) return '';
    final top = scaled.map((field) => field.max).reduce((a, b) => a > b ? a : b);
    final names = [
      for (final field in scaled)
        recordHeading(field, lang).replaceAll('\n', ' '),
    ];
    final last = names.removeLast();
    final list = names.isEmpty
        ? last
        : '${names.join(lang == 'ar' ? '، ' : ', ')}${lang == 'ar' ? ' و' : ' and '}$last';
    return lang == 'ar'
        ? '$list من ${lat(0)} إلى ${lat(top)}'
        : '$list ${scaled.length == 1 ? 'runs' : 'run'} from ${lat(0)} to ${lat(top)}';
  }

  /// One decimal at most, and no trailing ".0": an average of whole numbers
  /// that comes out whole reads as a number, not as a measurement to a tenth.
  String _fmt(double mean) {
    final rounded = (mean * 10).round() / 10;
    return rounded == rounded.roundToDouble()
        ? lat(rounded.toInt())
        : lat(rounded);
  }

  String _mean(String key) {
    final numbers = entries
        .map((entry) => entry.values[key])
        .whereType<num>()
        .map((value) => value.toDouble())
        .toList();
    if (numbers.isEmpty) return '';
    return _fmt(numbers.reduce((a, b) => a + b) / numbers.length);
  }

  Widget _cell(
    BuildContext context,
    String text, {
    required double width,
    required TextStyle? style,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsetsDirectional.only(end: 5),
      child: Text(text, style: style, softWrap: false),
    );
  }
}

/// A free-text answer is not a column: it has no width of its own and it is
/// what the note line under the row is for.
List<LogField> recordColumns() => spec.logFields
    .where((field) => field.kind != FieldKind.text && field.key != 'bp_dia')
    .toList();

/// A column's value for one entry. Blood pressure is the one column that holds
/// two numbers: "118/76". Where the diastolic was never recorded the cell shows
/// the systolic alone, with no slash, and the note under the table says how many
/// readings in the window are incomplete.
///
/// A dash was the wrong answer: "118/-" is punctuation standing where a decision
/// belongs, and a person who only remembers the top number is not a gap in the
/// data. They logged a real reading; it is the second number that is missing.
String recordEntryValue(LogField field, LogEntry entry, String lang) {
  if (field.key == 'bp') {
    final sys = entry.values['bp'];
    final dia = entry.values['bp_dia'];
    final sysText = sys == null ? '' : lat(sys);
    if (sysText.trim().isEmpty) return '';
    final diaText = dia == null ? '' : lat(dia);
    return diaText.trim().isEmpty ? sysText : '$sysText/$diaText';
  }
  return recordValue(field, entry.values[field.key], lang);
}

/// The entries whose blood pressure has only the systolic.
List<LogEntry> _incompleteReadings(List<LogEntry> entries) => entries.where((entry) {
      final sys = entry.values['bp'];
      final dia = entry.values['bp_dia'];
      return sys != null &&
          '$sys'.trim().isNotEmpty &&
          (dia == null || '$dia'.trim().isEmpty);
    }).toList();

/// Column headings short enough to fit a phone-width table. The log form keeps
/// the long label, because there it has a whole row to itself.
const _shortLabels = <String, List<String>>{
  'weight': ['Weight', 'الوزن'],
  'bp': ['BP', 'الضغط'],
  'symptoms': ['Feel', 'الشعور'],
  'movements': ['Move', 'الحركة'],
  'sleep': ['Sleep', 'النوم'],
  'mood': ['Mood', 'المزاج'],
};

String recordHeading(LogField field, String lang) {
  final pair = _shortLabels[field.key];
  return pair == null ? field.label(lang) : (lang == 'ar' ? pair[1] : pair[0]);
}

/// A stored value as it should read: numbers in Latin digits, a choice in the
/// language the person is reading, anything else as written.
/// A choice in a column, short enough to sit in one: "Less" under a "Move"
/// heading, where the log form has room for "Less than usual".
const _shortChoices = <String, List<String>>{
  'usual': ['Usual', 'كالمعتاد'],
  'less': ['Less', 'أقل'],
  'more': ['More', 'أكثر'],
};

String recordValue(LogField field, Object? value, String lang) {
  if (value == null) return '';
  final text = '$value';
  if (text.trim().isEmpty) return '';
  if (value is num) return lat(value);
  final short = _shortChoices[text];
  if (short != null) return lang == 'ar' ? short[1] : short[0];
  for (final choice in field.choices) {
    if (choice.value == text) return choice.label(lang);
  }
  return text;
}

/// The same table as text, for pasting into a message to a midwife. Columns are
/// padded so it stays a table wherever it is pasted.
List<String> recordTableLines(List<LogEntry> entries, String lang) {
  final columns = recordColumns();
  final headers = <String>[
    lang == 'ar' ? 'التاريخ' : 'Date',
    for (final field in columns) recordHeading(field, lang),
  ];
  final rows = <List<String>>[
    for (final entry in entries)
      <String>[
        shortDate(entry.date, lang),
        for (final field in columns) recordEntryValue(field, entry, lang),
      ],
  ];
  final widths = <int>[
    for (var i = 0; i < headers.length; i++)
      [headers[i].length, ...rows.map((row) => row[i].length)]
          .reduce((a, b) => a > b ? a : b),
  ];
  String pad(List<String> cells) {
    final buffer = StringBuffer();
    for (var i = 0; i < cells.length; i++) {
      buffer.write(cells[i]);
      if (i < cells.length - 1) {
        buffer.write(' ' * (widths[i] - cells[i].length + 2));
      }
    }
    return buffer.toString();
  }

  final lines = <String>[
    pad(headers),
    pad([for (final width in widths) '-' * width]),
  ];
  for (var i = 0; i < rows.length; i++) {
    lines.add(pad(rows[i]));
    final note = entries[i].note.trim();
    if (note.isNotEmpty) {
      lines.add('  ${t('notes', lang)}: $note');
    }
  }
  return lines;
}
