import 'package:material_ui/material_ui.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import '../signature/gestation.dart';
import 'threeam_content.dart';
import 'threeam_entry_page.dart';
import 'threeam_model.dart';
import 'threeam_search.dart';
import 'threeam_strings.dart';
import 'threeam_widgets.dart';
import '../../core/art/figures.dart';
import '../../core/art/motion.dart';

/// The index: the questions women actually ask at night.
///
/// Not a chat box and not a search over a model. She picks a question or types
/// a word, and every question opens three answers and the number. The number
/// sits above the list, on the screen and not behind a tap, because the one
/// thing that must never need scrolling is the way to call for help.
///
/// The half she is in comes first. The app already knows whether a birth date
/// has been entered, so a woman up at 3am with a two-week-old does not have to
/// scroll past twenty-one pregnancy questions to reach her own. When no birth
/// date is set the pregnancy half is first and nothing claims otherwise.
class ThreeAmPage extends StatefulWidget {
  const ThreeAmPage({super.key, required this.state});

  final AppState state;

  @override
  State<ThreeAmPage> createState() => _ThreeAmPageState();
}

class _ThreeAmPageState extends State<ThreeAmPage> {
  String _query = '';

  void _open(ThreeAmEntry entry) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ThreeAmEntryPage(state: widget.state, entry: entry),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final theme = Theme.of(context);
    final afterBirth = widget.state.dateFlag(kBirthDateKey) != null;
    final results = threeAmSearch(_query, lang);
    final pregnancy = <ThreeAmEntry>[];
    final after = <ThreeAmEntry>[];
    for (final entry in results) {
      (entry.stage == ThreeAmStage.pregnancy ? pregnancy : after).add(entry);
    }
    final firstStage =
        afterBirth ? ThreeAmStage.afterBirth : ThreeAmStage.pregnancy;

    return Scaffold(
      appBar: AppBar(title: Text(ta('title', lang))),
      body: Column(
        children: [
          // Outside the list, so it is on the screen before anything is read
          // and stays there while she scrolls.
          ThreeAmEmergencyStrip(lang: lang, countryCode: widget.state.country),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, gapM, 24, 40),
              children: [
                // The room at three in the morning, drawn and lit by one lamp.
                // It is the only dark drawing in the app, and it is here
                // because this is the screen someone opens in the dark.
                SizedBox(
                  height: 140,
                  child: DrawnArt(
                    period: const Duration(seconds: 14),
                    build: (t) => NightFigure(
                      t: t,
                      primary: const Color(0xFF3B6499),
                      feel: const Color(0xFFE8B27A),
                      surface: theme.colorScheme.surface,
                    ),
                  ),
                ),
                const SizedBox(height: gapM),
                Text(ta('intro', lang), style: theme.textTheme.bodyLarge),
                const SizedBox(height: gapS),
                Text(
                  ta('intro_list', lang),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: gapM),
                TextField(
                  decoration: InputDecoration(
                    hintText: ta('search_hint', lang),
                    prefixIcon: const Icon(Icons.search),
                  ),
                  onChanged: (value) => setState(() => _query = value.trim()),
                ),
                if (results.isEmpty) ...[
                  EmptyNote(ta('search_none', lang)),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Text(
                        ta('search_none_call', lang),
                        style: theme.textTheme.bodyLarge,
                      ),
                    ),
                  ),
                ],
                // Her own half first. The order is decided here, in one place,
                // rather than by the order the two blocks happen to be written
                // in: the note under the heading says why hers is at the top.
                for (final (stage, entries) in [
                  (ThreeAmStage.pregnancy, pregnancy),
                  (ThreeAmStage.afterBirth, after),
                ]..sort((a, b) => (a.$1 == firstStage ? 0 : 1)
                    .compareTo(b.$1 == firstStage ? 0 : 1)))
                  if (entries.isNotEmpty)
                    _section(
                      stage: stage,
                      entries: entries,
                      lang: lang,
                      note: stage == ThreeAmStage.afterBirth &&
                              firstStage == ThreeAmStage.afterBirth
                          ? ta('section_after_first', lang)
                          : null,
                    ),
                _sources(lang, theme),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _section({
    required ThreeAmStage stage,
    required List<ThreeAmEntry> entries,
    required String lang,
    String? note,
  }) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(
          stage == ThreeAmStage.pregnancy
              ? ta('section_pregnant', lang)
              : ta('section_after', lang),
        ),
        if (note != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: gapS),
            child: Text(
              note,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        // One card with hairlines between the rows: a list of questions, not a
        // column of floating cards.
        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (var i = 0; i < entries.length; i++) ...[
                if (i > 0) const Divider(height: 1),
                _row(entries[i], lang),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _row(ThreeAmEntry entry, String lang) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: () => _open(entry),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 12, 16),
        child: Row(
          children: [
            Expanded(
              child: Text(
                entry.question(lang),
                style: theme.textTheme.titleMedium,
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }

  Widget _sources(String lang, ThemeData theme) {
    final sources = threeAmCitedSources();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(ta('sources_title', lang)),
        Text(ta('sources_note', lang), style: theme.textTheme.bodyMedium),
        const SizedBox(height: gapS),
        for (final source in sources)
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: 4),
            child: Text(
              '· ${sourceLabel(source, lang)}',
              style: theme.textTheme.bodySmall,
            ),
          ),
        const SizedBox(height: gapM),
        Text(
          ta('not_diagnosis', lang),
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: gapS),
        Text(
          ta('offline', lang),
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
