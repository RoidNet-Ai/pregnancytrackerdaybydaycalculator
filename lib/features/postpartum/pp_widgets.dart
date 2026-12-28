/// The few pieces the postpartum pages share.
///
/// The pregnancy side already has its card and its tint block; these are the
/// same ideas with the postpartum source line attached, because every card in
/// this half of the app has to show where it came from and when it was read.
library;

import 'package:material_ui/material_ui.dart';

import '../../core/l10n/arabic.dart';
import '../../core/l10n/digits.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import '../../spec.dart';
import 'postpartum_models.dart';
import 'postpartum_strings.dart';

/// A white card on the tinted page, or on a white page a hairline box.
class PpBox extends StatelessWidget {
  const PpBox({super.key, required this.child, this.onWhite = false});

  final Widget child;
  final bool onWhite;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: gapM),
      padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 18, 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: onWhite
            ? Border.all(color: const Color(0xFFE6E2E4))
            : Border.all(
                color: Theme.of(context).colorScheme.outlineVariant
                    .withValues(alpha: 0.5),
              ),
      ),
      child: child,
    );
  }
}

/// Where a sentence came from and when it was read there.
///
/// Two lines, like the week cards: the body, then the day. On one line the date
/// breaks after a stray word in Arabic and reads as a mistake rather than as
/// metadata.
class PpSourceLine extends StatelessWidget {
  const PpSourceLine({super.key, required this.source, required this.checked, required this.lang});

  final Source source;
  final String checked;
  final String lang;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodySmall;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(sourceLabel(source, lang), style: style),
        Text(
          '${pp('checked', lang)} $checked',
          style: style?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

/// One sourced card: a title, a body, and the source under it.
class PpCardView extends StatelessWidget {
  const PpCardView({
    super.key,
    required this.card,
    required this.lang,
    this.onWhite = false,
  });

  final PpCard card;
  final String lang;
  final bool onWhite;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final alert = card.urgency == PpUrgency.now;
    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(card.body(lang), style: theme.textTheme.bodyLarge),
        const SizedBox(height: gapS),
        PpSourceLine(source: card.source, checked: card.checked(lang), lang: lang),
      ],
    );
    if (alert) {
      return TintBlock(
        label: card.title(lang),
        accent: theme.colorScheme.error,
        tint: theme.colorScheme.error.withValues(alpha: 0.06),
        mark: true,
        markGutter: true,
        child: body,
      );
    }
    return PpBox(
      onWhite: onWhite,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            card.title(lang),
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: gapS),
          body,
        ],
      ),
    );
  }
}

/// The urgency of a danger card, as a word in the card's own heading.
String ppUrgencyLabel(PpUrgency urgency, String lang) {
  switch (urgency) {
    case PpUrgency.now:
      return pp('urgent_now', lang);
    case PpUrgency.today:
      return pp('urgent_today', lang);
    case PpUrgency.soon:
      return pp('urgent_soon', lang);
  }
}

/// A day or a count, with its Arabic noun agreeing with it.
String ppCount(int n, String lang, {required String one, required String two, required String few, required String many, required String singular, required String plural}) =>
    countWithUnit(n, lang,
        one: one, two: two, few: few, many: many, singular: singular, plural: plural);

/// A duration in minutes, written as hours and minutes past sixty.
String ppMinutes(int minutes, String lang) {
  if (minutes < 60) return '${lat(minutes)} ${pp('minutes', lang)}';
  final hours = minutes ~/ 60;
  final rest = minutes % 60;
  final hourWord = lang == 'ar'
      ? (hours == 1 ? 'ساعة' : (hours == 2 ? 'ساعتان' : '$hours ساعات'))
      : '${lat(hours)} h';
  if (rest == 0) return hourWord;
  return '$hourWord ${lat(rest)} ${pp('minutes', lang)}';
}
