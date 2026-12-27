import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import 'shared_set_page.dart';
import '../../data/standing_cards.dart';
import '../../spec.dart';

/// The week in full: the depth behind the week page, one idea a card.
///
/// The week page is the surface and it stays the surface. This is where the
/// rest of the week lives, and the reader reaches it in one tap rather than
/// walking past eighty cards to find the size. A card here is one thought with
/// its own heading, its own source and the date that source was read, because
/// a card that cannot say where it came from is a claim this app cannot keep.
///
/// The groups are read in the order the owner set: the baby, her body, the
/// appointments, what to ask, what to avoid, and the flags. The flags are not
/// another kind of card: they keep the alert tint and the dot the red flag
/// page uses, so the one part of this page that must be found in a hurry is
/// found by colour rather than by scrolling.
class WeekCardsPage extends StatefulWidget {
  const WeekCardsPage({super.key, required this.state, required this.index});

  final AppState state;
  final int index;

  @override
  State<WeekCardsPage> createState() => _WeekCardsPageState();
}

class _WeekCardsPageState extends State<WeekCardsPage> {
  /// One key per card, so the index can put a card at the top of the screen.
  ///
  /// The index is not a filter and not a second page: a week of eighty cards
  /// cannot be read by scrolling until the right one appears, so the week's
  /// cards are listed above them and a tap puts that card where the reader is
  /// looking. The map is keyed by the card itself, because two cards may share
  /// a title and only the object tells them apart.
  final _keys = <WeekCard, GlobalKey>{};

  /// Which group of the contents page is open. One at a time, and none by
  /// default: the closed page shows the shape of the week in one screen, and a
  /// tap shows the titles of the group the reader wants.
  CardGroup? _open;

  GlobalKey _keyFor(WeekCard card) =>
      _keys.putIfAbsent(card, () => GlobalKey());

  void _jump(WeekCard card) {
    final target = _keyFor(card).currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
      alignment: 0.02,
    );
  }

  List<(CardGroup, String)> _groups(String lang) => [
        (CardGroup.baby, t('cards_baby', lang)),
        (CardGroup.body, t('cards_body', lang)),
        (CardGroup.appointments, t('cards_appointments', lang)),
        (CardGroup.ask, t('cards_ask', lang)),
        (CardGroup.avoid, t('cards_avoid', lang)),
        (CardGroup.flags, t('cards_flags', lang)),
      ];

  List<WeekCard> _standing() => standingCards;

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final week = spec.weeks[widget.index];

    return Scaffold(
      // A page that is read, like the week page it opens from, so it gets the
      // white reading surface rather than the tinted browsing one.
      backgroundColor: Colors.white,
      // The week's own title is too long for an app bar and truncates, so the
      // bar carries the number and the page's first heading carries the rest.
      appBar: AppBar(
        title: Text(
          lang == 'ar'
              ? 'الأسبوع ${lat(week.weekNumber)}'
              : 'Week ${lat(week.weekNumber)}',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, gapM, 24, 40),
        children: [
          _index(week, lang, theme),
          for (final (group, heading) in _groups(lang)) ...[
            for (final card in week.cards.where((c) => c.group == group && c.visibleIn(lang))) ...[
              if (card == week.cards.firstWhere((c) => c.group == group && c.visibleIn(lang)))
                SectionLabel(heading),
              KeyedSubtree(
                key: _keyFor(card),
                child: _card(card, group, theme, scheme, lang),
              ),
            ],
          ],
          // The cards that hold whatever week she is in. They live in one file
          // and are rendered here rather than copied into the week, and they
          // are not part of the week's own count.
          if (_standing().isNotEmpty) ...[
            SectionLabel(t('cards_standing', lang)),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(2, 0, 2, gapM),
              child: Text(
                t('cards_standing_note', lang),
                style: theme.textTheme.bodySmall,
              ),
            ),
            for (final card in _standing())
              KeyedSubtree(
                key: _keyFor(card),
                child: _card(card, card.group, theme, scheme, lang),
              ),
          ],
        ],
      ),
    );
  }

  /// The week's cards, as a contents page: group headings with their counts.
  ///
  /// Eighty-eight titles in a column is not an index, it is a second page - it
  /// pushed the first card four screens down. So the closed page shows the
  /// shape of the week in one screen, and a tap opens that group's titles in
  /// place. One group at a time, because the point is to find a card rather
  /// than to read the list.
  Widget _index(Week week, String lang, ThemeData theme) {
    final style = theme.textTheme.bodyLarge;
    return _CardBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t('cards_index', lang),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          for (final (group, heading) in _groups(lang))
            if (week.cards.any((c) => c.group == group && c.visibleIn(lang)))
              _indexGroup(group, heading, week, lang, theme, style),
          if (_standing().isNotEmpty)
            _indexGroup(
              CardGroup.standing,
              t('cards_standing', lang),
              week,
              lang,
              theme,
              style,
              count: _standing().length,
            ),
        ],
      ),
    );
  }

  Widget _indexGroup(
    CardGroup group,
    String heading,
    Week week,
    String lang,
    ThemeData theme,
    TextStyle? style, {
    int? count,
  }) {
    final cards = group == CardGroup.standing
        ? _standing()
        : week.cards.where((c) => c.group == group && c.visibleIn(lang)).toList();
    final open = _open == group;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => setState(() => _open = open ? null : group),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      heading,
                      style: style?.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ),
                  Text(
                    lat(count ?? cards.length),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    open ? Icons.expand_less : Icons.expand_more,
                    size: 20,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
        ),
        if (open)
          for (final card in cards)
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  setState(() => _open = null);
                  _jump(card);
                },
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(start: 12, top: 5, bottom: 5),
                  child: Text(card.title(lang), style: style),
                ),
              ),
            ),
      ],
    );
  }

  Widget _card(
    WeekCard card,
    CardGroup group,
    ThemeData theme,
    ColorScheme scheme,
    String lang,
  ) {
    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(card.body(lang), style: theme.textTheme.bodyLarge),
        const SizedBox(height: gapS),
        _sourceLine(card, lang, theme),
      ],
    );
    if (group == CardGroup.flags) {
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
    final box = _CardBox(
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
              if (card.opensWeek != null || card.opensSet != null)
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: gapS),
                  child: Icon(
                    Icons.chevron_right,
                    color: scheme.primary,
                  ),
                ),
            ],
          ),
          const SizedBox(height: gapS),
          body,
        ],
      ),
    );
    final setId = card.opensSet;
    if (setId != null) {
      return InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => SharedSetPage(state: widget.state, setId: setId),
          ),
        ),
        child: box,
      );
    }
    final opens = card.opensWeek;
    if (opens == null) return box;
    final target = spec.weeks.indexWhere(
      (w) => w.phase == WeekPhase.pregnancy && w.weekNumber == opens,
    );
    if (target == -1) return box;
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => WeekCardsPage(state: widget.state, index: target),
        ),
      ),
      child: box,
    );
  }

  /// Where this card came from and when it was last read there.
  ///
  /// It sits on the card rather than in a list at the foot of the page: the
  /// reader who doubts one sentence needs the source beside that sentence, and
  /// a page that ends in a bibliography is a page whose cards cannot be
  /// checked one at a time.
  Widget _sourceLine(WeekCard card, String lang, ThemeData theme) {
    final style = theme.textTheme.bodySmall;
    // Two lines, deliberately: the body it came from, then the day it was
    // read there. On one line the date breaks after a stray word in Arabic and
    // after the year in English, which reads as a mistake rather than as
    // metadata.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(sourceLabel(card.source, lang), style: style),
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
class _CardBox extends StatelessWidget {
  const _CardBox({required this.child});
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
