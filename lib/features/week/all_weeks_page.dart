import 'package:material_ui/material_ui.dart';

import '../../core/art/weeks_ruler.dart';
import '../../core/l10n/arabic.dart';
import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/theme/spacing.dart';
import '../../core/state/app_state.dart';
import '../../data/app_spec.dart';
import '../../spec.dart';
import '../signature/gestation.dart';
import 'week_page.dart';

/// The front door to the week cards.
///
/// The cards used to be reachable only from inside a week, which meant the one
/// thing worth reading was invisible unless you already knew it was there, and
/// a reader in week 6 could not open week 22 at all. This page is the index of
/// what has been written: every week that has cards, with its count, opening
/// into that week's cards.
///
/// It takes no week from the reader's own position on purpose. Nothing here
/// depends on where she is in her pregnancy.
class AllWeeksPage extends StatelessWidget {
  const AllWeeksPage({super.key, required this.state});
  final AppState state;

  /// The week's title without the "Week 12:" prefix, because the row already
  /// says which week it is and the heading should say what the week holds.
  String _what(String lang, Week week) {
    final title = week.title(lang);
    final colon = title.indexOf(':');
    return colon == -1 ? title : title.substring(colon + 1).trim();
  }

  /// "8 بطاقات", not "8 بطاقة": a count from 3 to 10 takes the plural in
  /// Arabic, and the row is the first place a reader sees a number next to a
  /// noun. English needs only the singular at one.
  String _count(int n, String lang) => countWithUnit(
        n,
        lang,
        one: 'بطاقة واحدة',
        two: 'بطاقتان',
        few: 'بطاقات',
        many: 'بطاقة',
        singular: 'card',
        plural: 'cards',
      );

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final theme = Theme.of(context);
    // Every pregnancy week, written or not. A list that leaves out the weeks
    // nobody has written yet reads as an app with nothing for them, and the
    // gap is the honest thing to show: greyed, named, and not tappable.
    // The pregnancy weeks only, and the last of them is the end of the scale.
    //
    // spec.weeks holds 54 entries: 42 pregnancy weeks and then 12 after-birth
    // weeks. Handing all 54 to the ruler drew 54 marks - teal 1 to 12, pale 13
    // to 42, then teal again for the postnatal tail, where "pale" means "not
    // written yet" in one place and "after the birth" in another. And clamping
    // the pin to spec.weeks.last.weekNumber clamped it to 12, so every week from
    // 13 to 42 was drawn as week 12: a woman at 30 saw the pin on 12. Both come
    // from the same mistake - treating the whole list as the pregnancy scale.
    final pregnancyWeeks = <int>[
      for (final w in spec.weeks)
        if (w.phase == WeekPhase.pregnancy) w.weekNumber,
    ];
    final lastPregnancyWeek = pregnancyWeeks.isEmpty ? 42 : pregnancyWeeks.last;
    // Her week, from the same due date every other screen reads, or null when
    // she has not entered one. Clamped to the pregnancy scale, so a due date
    // months away cannot draw a position past the last tick.
    final due = state.dateFlag(kDueDateKey);
    final current = due == null
        ? null
        : weeksPregnant(dueDate: due, now: DateTime.now())
            .clamp(1, lastPregnancyWeek);
    final rows = <int>[
      for (var i = 0; i < spec.weeks.length; i++)
        if (spec.weeks[i].phase == WeekPhase.pregnancy) i,
    ];

    return Scaffold(
      // A reading screen, like the week pages it opens into.
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text(t('all_weeks', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, gapM, 24, 40),
        children: [
          // Where she is, drawn across the whole forty-two weeks, before the
          // words. Null when the app does not know her week: the ruler then goes
          // pale and draws no stem, rather than inventing a position.
          WeeksRuler(
            weeks: pregnancyWeeks,
            current: current,
            rtl: lang == 'ar',
            semanticsLabel: t('weeks_ruler_label', lang),
          ),
          const SizedBox(height: gapS),
          Text(
            t('all_weeks_note', lang),
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 6),
          Text(
            t('this_week_free', lang),
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: gapS),
          Text(
            t('all_weeks_rest', lang),
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: gapM),
          Card(
            child: Column(
              children: [
                for (final index in rows)
                  if (spec.weeks[index].cards.isEmpty)
                    ListTile(
                      enabled: false,
                      title: Text(
                        lang == 'ar'
                            ? 'الأسبوع ${lat(spec.weeks[index].weekNumber)}'
                            : 'Week ${lat(spec.weeks[index].weekNumber)}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: theme.disabledColor,
                        ),
                      ),
                      subtitle: Text(
                        _what(lang, spec.weeks[index]),
                        style: TextStyle(color: theme.disabledColor),
                      ),
                      trailing: Text(
                        t('week_pending', lang),
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: theme.disabledColor),
                      ),
                    )
                  else
                    ListTile(
                      title: Text(
                        lang == 'ar'
                            ? 'الأسبوع ${lat(spec.weeks[index].weekNumber)}'
                            : 'Week ${lat(spec.weeks[index].weekNumber)}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      subtitle: Text(_what(lang, spec.weeks[index])),
                      trailing: SizedBox(
                        width: 118,
                        child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          if (current == spec.weeks[index].weekNumber)
                            Text(
                              t('current_week', lang),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          Text(
                            '${_count(spec.weeks[index].cards.length, lang)} · ${t('free_label', lang)}',
                            style: theme.textTheme.bodySmall,
                            textAlign: TextAlign.end,
                          ),
                        ],
                        ),
                      ),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              WeekPage(state: state, index: index),
                        ),
                      ),
                    ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
