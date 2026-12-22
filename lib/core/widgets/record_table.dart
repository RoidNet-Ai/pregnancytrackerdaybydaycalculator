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
    final cells = <LogField, List<String>>{
      for (final field in columns)
        field: <String>[
          recordHeading(field, lang),
          for (final entry in entries) recordEntryValue(field, entry, lang),
          _average(field),
        ],
    };

    return LayoutBuilder(builder: (context, constraints) {
      // One gap for every column, as wide as the card can hold.
      //
      // The gap used to be a flat 5 px inside each cell, and a column is as wide
      // as its widest string, so a column whose widest string was a value left 5
      // px before the next column while a column whose widest string was its
      // heading left forty. "Usual 6" read as one value, in both languages, and
      // the Arabic word is a different width from the English one so the defect
      // was not the same number of pixels in both. Solved once from the width the
      // card actually has: the tightest gap in the table is the gap everywhere in
      // it, and the table fills the card instead of stopping short of the edge.
      final widest = <double>[
        _widestOf(context, dateCells, headerStyle, cellStyle),
        for (final field in columns)
          _widestOf(context, cells[field]!, headerStyle, cellStyle),
      ];
      final sumWidest = widest.fold<double>(0, (a, b) => a + b);
      // The card's own horizontal padding is not width the table can use, and
      // the builder sits above the card: solving the gap against the full width
      // made the table 24 dp wider than the card and the last column was cut by
      // the edge of the phone ("Mood" printed as "Moc").
      final usable = constraints.maxWidth - 2 * _cardPadH;
      final gap = ((usable - sumWidest) / widest.length).clamp(8.0, 14.0);
      final dateWidth = widest.first + gap;
      final widths = <LogField, double>{
        for (var i = 0; i < columns.length; i++) columns[i]: widest[i + 1] + gap,
      };
      final total = dateWidth +
          columns.fold<double>(0, (sum, field) => sum + widths[field]!);

      final weeks = reportWeeks(entries);
      final layout = _Layout(
        dateHeading: dateCells.first,
        dateWidth: dateWidth,
        widths: widths,
        total: total,
        headerStyle: headerStyle,
        cellStyle: cellStyle,
      );

      // A week per card. Twenty-eight rows in one card is a wall: the eye has no
      // place to stop and the page has no shape. The summary above says what the
      // page covers, and each card below says what one week held - and the gap
      // between two cards is a real edge on the screen, not a place a crop has to
      // pretend is one.
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final week in weeks) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(_cardPadH, 12, _cardPadH, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding:
                          const EdgeInsetsDirectional.only(start: 4, bottom: 6),
                      child: Text(
                        weekHeading(week, lang),
                        style: theme.textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                    _rows(context, layout, week.entries),
                    // The note is the only place that says a reading is half a
                    // reading, so it rides in the card that holds the reading
                    // rather than under the page where it would name rows the
                    // card above it does not hold.
                    if (columns.any((field) => field.key == 'bp') &&
                        (_bpPairs(week.entries).isNotEmpty ||
                            _incompleteReadings(week.entries).isNotEmpty)) ...[
                      const SizedBox(height: 8),
                      Text(_bpNote(lang, week.entries),
                          style: theme.textTheme.bodySmall),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          // One mean for the record, in the columns it belongs to. A week's mean
          // beside a four-week record would be a number with an invisible
          // denominator, so the mean stays a single line under the weeks.
          Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(_cardPadH, 12, _cardPadH, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _cell(context, t('average', lang),
                            width: dateWidth, style: headerStyle),
                        for (final field in columns)
                          _cell(context, cells[field]!.last,
                              width: widths[field]!, style: headerStyle),
                      ],
                    ),
                  ),
                  if (columns.any((field) => field.kind == FieldKind.scale)) ...[
                    const SizedBox(height: 4),
                    Text(_scaleNote(columns, lang),
                        style: theme.textTheme.bodySmall),
                  ],
                ],
              ),
            ),
          ),
        ],
      );
    });
  }

  /// The rows of one card: the column headings, then a row per entry, with the
  /// note under the row it belongs to. Every width was measured over the whole
  /// report, so a column sits in the same place in every card on the page.
  Widget _rows(BuildContext context, _Layout layout, List<LogEntry> rows) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final columns = recordColumns();
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _cell(context, layout.dateHeading,
                  width: layout.dateWidth, style: layout.headerStyle),
              for (final field in columns)
                _cell(context, recordHeading(field, lang),
                    width: layout.widths[field]!, style: layout.headerStyle),
            ],
          ),
          Divider(height: 12, color: scheme.outlineVariant),
          for (var i = 0; i < rows.length; i++) ...[
            Row(
              children: [
                _cell(context, shortDate(rows[i].date, lang),
                    width: layout.dateWidth, style: layout.cellStyle),
                for (final field in columns)
                  _cell(context, recordEntryValue(field, rows[i], lang),
                      width: layout.widths[field]!, style: layout.cellStyle),
              ],
            ),
            if (rows[i].note.trim().isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 2, bottom: 4),
                child: SizedBox(
                  width: layout.total,
                  child: Text(
                    rows[i].note.trim(),
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              ),
            if (i < rows.length - 1)
              Divider(
                height: 10,
                color: scheme.outlineVariant.withValues(alpha: 0.5),
              ),
          ],
        ],
      ),
    );
  }

  /// The widest string in a column, measured with the style it is drawn in.
  /// The gap between columns is added once for the whole table, not here.
  double _widestOf(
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
    return widest.ceilToDouble();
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

  List<LogEntry> _bpPairs([List<LogEntry>? rows]) => (rows ?? entries).where((entry) {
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

  String _bpNote(String lang, List<LogEntry> rows) {
    final incomplete = _incompleteReadings(rows).length;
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

/// The column widths and styles solved once for the whole report, so every card
/// on the page lines up with every other one.
class _Layout {
  const _Layout({
    required this.dateHeading,
    required this.dateWidth,
    required this.widths,
    required this.total,
    required this.headerStyle,
    required this.cellStyle,
  });

  final String dateHeading;
  final double dateWidth;
  final Map<LogField, double> widths;
  final double total;
  final TextStyle? headerStyle;
  final TextStyle cellStyle;
}

/// The card's horizontal padding. Named because the column gap is solved
/// against the width that is left after it.
const double _cardPadH = 12;

/// One week of the record: the entries a single card holds, newest first.
class ReportWeek {
  const ReportWeek({required this.entries});

  final List<LogEntry> entries;
}

/// The record split into weeks, newest first, seven days at a time counted back
/// from the newest entry.
///
/// Counted back from the last thing recorded rather than from a calendar week:
/// the page is a record of what a person logged, and someone who logged on a
/// Thursday wants the card that ends on that Thursday, not the one the calendar
/// happened to start on a Monday.
List<ReportWeek> reportWeeks(List<LogEntry> entries) {
  if (entries.isEmpty) return const <ReportWeek>[];
  final first = entries.first.date;
  final newest = DateTime(first.year, first.month, first.day);
  final buckets = <int, List<LogEntry>>{};
  for (final entry in entries) {
    final day = DateTime(entry.date.year, entry.date.month, entry.date.day);
    final away = newest.difference(day).inDays;
    final index = away <= 0 ? 0 : away ~/ 7;
    (buckets[index] ??= <LogEntry>[]).add(entry);
  }
  final keys = buckets.keys.toList()..sort();
  return <ReportWeek>[
    for (final key in keys) ReportWeek(entries: buckets[key]!),
  ];
}

/// "12 Dec to 18 Dec", and the single day where a week holds one entry.
String weekHeading(ReportWeek week, String lang) {
  final newest = shortDate(week.entries.first.date, lang);
  final oldest = shortDate(week.entries.last.date, lang);
  if (newest == oldest) return newest;
  return lang == 'ar' ? 'من $oldest إلى $newest' : '$oldest to $newest';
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
  'symptoms': ['Body', 'الجسم'],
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
