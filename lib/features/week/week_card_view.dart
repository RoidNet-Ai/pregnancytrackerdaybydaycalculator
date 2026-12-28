import 'package:material_ui/material_ui.dart';

import '../../core/l10n/strings.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import '../../data/checklist.dart';
import '../../spec.dart';

/// One week card, drawn on its own.
///
/// It used to live inside the week page, which meant the only way to look at a
/// card was to open a week and scroll to it, and a card below the fold was
/// never photographed by anything. 148 of the 204 cards in weeks 13 to 27 had
/// never been seen by a person. The card is the unit the app is made of, so it
/// is a widget: a test can build one in a surface exactly its own size, and the
/// sweep that shoots every card stops depending on where a page happens to
/// scroll.
class WeekCardView extends StatelessWidget {
  const WeekCardView({super.key, required this.card, required this.lang});

  final WeekCard card;
  final String lang;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(card.body(lang), style: theme.textTheme.bodyLarge),
        const SizedBox(height: gapS),
        _sourceLine(theme),
        if (card.opensCheck != null) ...[
          const SizedBox(height: gapS),
          Text(
            _checkLabel(card.opensCheck!),
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ],
    );
    if (card.group == CardGroup.flags) {
      // A flag is the same object it is on the red flag page: the alert tint,
      // the mark, the heading in the alert colour. It is not another kind of
      // card, so the one part of this page that must be found in a hurry is
      // found by colour rather than by scrolling.
      return TintBlock(
        label: card.title(lang),
        accent: scheme.error,
        tint: scheme.error.withValues(alpha: 0.06),
        mark: true,
        child: body,
      );
    }
    final points = card.opensWeek != null ||
        card.opensSet != null ||
        card.opensSection != null;
    return CardBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  card.title(lang),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (points)
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: gapS),
                  child: Icon(Icons.chevron_right, color: scheme.primary),
                ),
            ],
          ),
          const SizedBox(height: gapS),
          body,
        ],
      ),
    );
  }

  /// The checklist's own words for the line a pointer card stands in for.
  ///
  /// The card carries the id and this prints the label, so the dates are shown
  /// from the one place that owns them instead of being copied into a card.
  String _checkLabel(String id) {
    final item = prenatalChecklist.firstWhere((c) => c.id == id);
    return item.label(lang);
  }

  /// Where this card came from and when it was last read there.
  ///
  /// It sits on the card rather than in a list at the foot of the page: the
  /// reader who doubts one sentence needs the source beside that sentence, and
  /// a page that ends in a bibliography is a page whose cards cannot be
  /// checked one at a time.
  Widget _sourceLine(ThemeData theme) {
    final style = theme.textTheme.bodySmall;
    // Two lines, deliberately: the body it came from, then the day it was
    // read there. On one line the date breaks after a stray word in Arabic and
    // after the year in English, which reads as a mistake rather than as
    // metadata.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(sourceLabel(card.source, lang), style: style),
        if (card.alsoSource != null)
          Text(sourceLabel(card.alsoSource!, lang), style: style),
        Text(
          '${t('cards_checked', lang)} ${card.checked(lang)}',
          style: style?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

/// A card on a white page: a hairline, not a shadow and not a tint.
///
/// Twenty of these in a row are read as a list of thoughts. A shadow on each
/// of them would make twenty raised objects, and a tint on each would make the
/// page a pattern; a hairline makes the boundary without becoming the subject.
class CardBox extends StatelessWidget {
  const CardBox({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: gapM),
      padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 18, 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE6E2E4)),
      ),
      child: child,
    );
  }
}
