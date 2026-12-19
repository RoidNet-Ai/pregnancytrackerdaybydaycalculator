/// Latin digits everywhere. The owner rules forbid Arabic-Indic digits in the
/// UI, so numbers are formatted with this helper rather than a locale-aware
/// NumberFormat.
String lat(Object value) {
  final raw = value.toString();
  const arabic = '\u0660\u0661\u0662\u0663\u0664\u0665\u0666\u0667\u0668\u0669';
  final buffer = StringBuffer();
  for (final unit in raw.runes) {
    final ch = String.fromCharCode(unit);
    final index = arabic.indexOf(ch);
    buffer.write(index >= 0 ? index.toString() : ch);
  }
  return buffer.toString();
}

String latDate(DateTime date) =>
    '${lat(date.year)}-${lat(date.month.toString().padLeft(2, '0'))}-${lat(date.day.toString().padLeft(2, '0'))}';

/// A number that carries a sign, a currency symbol or a percent, as one
/// left-to-right run. In a right-to-left line "2%" is reordered so the sign
/// lands on the wrong side of the number; the isolate keeps it reading as it
/// was written. Every such figure in this app goes through here.
String ltrRun(String text) => '\u2066$text\u2069';

String percentLabel(num value) => ltrRun('${lat(value)}%');

/// A weight or other signed measurement, e.g. "+1.2 kg".
String signedLabel(num value, String unit) {
  final sign = value > 0 ? '+' : (value < 0 ? '-' : '');
  return ltrRun('$sign${lat(value.abs())} $unit');
}
