import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import 'shared_set_page.dart';
import 'week_card_view.dart';
import '../guide/guide_page.dart';
import '../../data/standing_cards.dart';
import '../../spec.dart';

/// The week in full, as short cards behind simple doors.
///
/// Owner rule 2026-12-29: written content must never open as a long
/// newspaper wall. Competitors (Flo, What to Expect, BabyCenter)
/// present a week as baby / body / tips cards with depth behind a
/// tap. So: search + group filter chips at the top, then short
/// cards only - title, a few lines, "Read more" opens the rest in
/// place. Every card and source is preserved.
class WeekCardsPage extends StatefulWidget {
  const WeekCardsPage({super.key, required this.state, required this.index});

  final AppState state;
  final int index;

  @override
  State<WeekCardsPage> createState() => _WeekCardsPageState();
}

class _WeekCardsPageState extends State<WeekCardsPage> {
  CardGroup? _filter;
  String _query = '';

  List<(CardGroup, String)> _groups(String lang) => [
        (CardGroup.baby, t('cards_baby', lang)),
        (CardGroup.body, t('cards_body', lang)),
        (CardGroup.appointments, t('cards_appointments', lang)),
        (CardGroup.ask, t('cards_ask', lang)),
        (CardGroup.avoid, t('cards_avoid', lang)),
        (CardGroup.flags, t('cards_flags', lang)),
        (CardGroup.standing, t('cards_standing', lang)),
      ];

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final theme = Theme.of(context);
    final week = spec.weeks[widget.index];
    final all = <WeekCard>[
      ...week.cards.where((c) => c.visibleIn(lang)),
      ...standingCards,
    ];
    bool matches(WeekCard c) {
      if (_filter != null && c.group != _filter) return false;
      if (_query.isEmpty) return true;
      final q = _query.toLowerCase();
      return c.title(lang).toLowerCase().contains(q) ||
          c.body(lang).toLowerCase().contains(q);
    }

    final shown = all.where(matches).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          lang == 'ar'
              ? 'الأسبوع ${lat(week.weekNumber)}'
              : 'Week ${lat(week.weekNumber)}',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, gapM, 20, 40),
        children: [
          Text(
            _cleanTitle(week.title(lang)),
            style: theme.textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          Text(
            '${lat(all.length)} ${t('cards_unit', lang)} · ${t('this_week_free', lang)}',
            style: theme.textTheme.bodyLarge
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              hintText: t('search_cards', lang),
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onChanged: (v) => setState(() => _query = v.trim()),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: ChoiceChip(
                    label: Text(t('filter_all', lang)),
                    selected: _filter == null,
                    onSelected: (_) => setState(() => _filter = null),
                  ),
                ),
                for (final (group, heading) in _groups(lang))
                  if (all.any((c) => c.group == group))
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: ChoiceChip(
                        label: Text(
                            '$heading · ${lat(all.where((c) => c.group == group).length)}'),
                        selected: _filter == group,
                        onSelected: (v) =>
                            setState(() => _filter = v ? group : null),
                      ),
                    ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          if (shown.isEmpty) EmptyNote(t('nothing_found', lang)),
          for (final (group, heading) in _groups(lang))
            if (shown.any((c) => c.group == group)) ...[
              if (_filter == null && _query.isEmpty) SectionLabel(heading),
              for (final card in shown.where((c) => c.group == group))
                _card(card, lang),
            ],
        ],
      ),
    );
  }

  String _cleanTitle(String title) {
    final i = title.indexOf(':');
    if (i < 0 || i > 24) return title;
    return title.substring(i + 1).trim();
  }

  Widget _card(WeekCard card, String lang) {
    final box = WeekCardView(card: card, lang: lang);
    final sectionId = card.opensSection;
    if (sectionId != null) {
      return InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) =>
                GuidePage(state: widget.state, sectionId: sectionId),
          ),
        ),
        child: box,
      );
    }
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
}
