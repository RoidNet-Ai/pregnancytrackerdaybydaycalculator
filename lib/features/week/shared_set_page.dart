import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import '../../data/shared_sets.dart';
import '../../spec.dart';

/// A set of cards that belongs to a stretch of weeks rather than to one week.
///
/// The second trimester's symptoms persist from week 13 to week 27. Written
/// once, they live here, and every week in the range carries one card that
/// opens this page. The same page will serve the third trimester's set.
class SharedSetPage extends StatelessWidget {
  const SharedSetPage({super.key, required this.state, required this.setId});
  final AppState state;
  final String setId;

  /// The set this page shows, read from the data rather than switched on here.
  /// An id that names nothing renders an empty page; a card can only reach
  /// this screen with an id that exists, which a test asserts.
  SharedSet? get _set => sharedSets[setId];

  List<WeekCard> get _cards => _set?.cards ?? const <WeekCard>[];

  String _title(String lang) => _set?.title(lang) ?? '';

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final theme = Theme.of(context);
    final cards = _cards;
    final groups = <CardGroup, List<WeekCard>>{};
    for (final card in cards) {
      groups.putIfAbsent(card.group, () => <WeekCard>[]).add(card);
    }
    String heading(CardGroup group) => switch (group) {
          CardGroup.baby => t('cards_baby', lang),
          CardGroup.body => t('cards_body', lang),
          CardGroup.appointments => t('cards_appointments', lang),
          CardGroup.ask => t('cards_ask', lang),
          CardGroup.avoid => t('cards_avoid', lang),
          CardGroup.flags => t('cards_flags', lang),
          CardGroup.standing => t('cards_standing', lang),
        };

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text(_title(lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, gapM, 24, 40),
        children: [
          Text(
            lang == 'ar'
                ? '${lat(cards.length)} ${t('cards_unit', lang)} مكتوبة مرة واحدة، ${_set?.appliesAr}.'
                : '${lat(cards.length)} ${t('cards_unit', lang)}, written once, and ${_set?.appliesEn}.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: gapM),
          Card(
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(18, 14, 18, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final entry in groups.entries)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(heading(entry.key),
                                style: theme.textTheme.bodyLarge),
                          ),
                          Text(lat(entry.value.length),
                              style: theme.textTheme.bodySmall),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          for (final entry in groups.entries) ...[
            SectionLabel(heading(entry.key)),
            for (final card in entry.value)
              Card(
                margin: const EdgeInsets.only(bottom: gapM),
                child: Padding(
                  padding:
                      const EdgeInsetsDirectional.fromSTEB(18, 16, 18, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        card.title(lang),
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: gapS),
                      Text(card.body(lang),
                          style: theme.textTheme.bodyLarge),
                      const SizedBox(height: gapS),
                      if (card.alsoSource != null)
                        Text(sourceLabel(card.alsoSource!, lang),
                            style: Theme.of(context).textTheme.bodySmall),
                      Text(sourceLabel(card.source, lang),
                          style: theme.textTheme.bodySmall),
                      Text(
                        '${t('cards_checked', lang)} ${card.checked(lang)}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}
