import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import '../../spec.dart';
import 'week_cards_page.dart';
import '../../core/art/size_bullet.dart';

/// One week of the plan, on a page of its own.
///
/// The card on the home screen has room for the title, the illustration and the
/// next step, and that is all it should have: it is a glance, not a page. The
/// six fields the plan was written with live here, in the order they were
/// written, one under its own heading, in a single vertical scroll so there is
/// one thing to read at a time and nothing to swipe past or guess at.
///
/// The order is the brief's: the title, what is happening with the baby, what
/// she may feel, what her body is doing, the size, the tip, and then the steps
/// for the week as checkboxes. A week with no size and no steps (the three
/// dating weeks) says so in words rather than showing an empty list.
class WeekPage extends StatelessWidget {
  const WeekPage({super.key, required this.state, required this.index});

  final AppState state;
  final int index;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final ar = lang == 'ar';
    final theme = Theme.of(context);
    final week = spec.weeks[index];
    // Weeks 1 to 3 are the period, the days before ovulation, fertilisation.
    // They are in the plan because a person who has just missed a period is
    // looking for exactly that, and they have no size and no steps on purpose.
    final dating = week.phase == WeekPhase.pregnancy && week.weekNumber <= 3;

    // Five kinds of block, and they do not look the same: the hue names the
    // kind, the ground is a tint of it, and the text is the same ink on all of
    // them. The neutral two are the reference blocks - the size and the tip are
    // something to know, not something to feel.
    final scheme = theme.colorScheme;
    Widget field(String heading, String text, Color accent, {Color? tint}) {
      if (text.trim().isEmpty) return const SizedBox.shrink();
      return TintBlock(
        label: heading,
        accent: accent,
        tint: tint,
        child: ShortText(text: text, lang: lang),
      );
    }

    return Scaffold(
      // A page that is read for minutes rather than scanned gets white behind
      // the text. The tint stays on the browsing screens, where the cards are
      // what the eye moves between.
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          ar ? 'الأسبوع ${lat(week.weekNumber)}' : 'Week ${lat(week.weekNumber)}',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
        children: [
          Container(
            height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                colors: [scheme.primary, scheme.secondary],
                begin: AlignmentDirectional.topStart,
                end: AlignmentDirectional.bottomEnd,
              ),
            ),
            alignment: Alignment.center,
            child: Icon(Icons.favorite, color: Colors.white, size: 56),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 4, 0),
            child: Text(week.title(lang), style: theme.textTheme.headlineSmall),
          ),
          // Said once, at the top of the page, because every instruction below
          // it is England's: the appointments, the screening offers, the
          // vaccinations and the phone number she is told to call.
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 4, 0),
            child: Text(
              t('guidance_england', lang),
              style: theme.textTheme.bodySmall,
            ),
          ),
          const SizedBox(height: gapM),
          field(t('week_baby', lang), week.development(lang), scheme.primary),
          field(t('week_feel', lang), week.symptoms(lang), scheme.secondary),
          field(t('week_body', lang), week.body(lang), scheme.tertiary),
          if (week.size(lang).isNotEmpty)
            TintBlock(
              // No heading. "About the size of a carrot" already says what the
              // block is about, and a heading, a sentence and a caveat is three
              // registers for two facts. There used to be a painted shape here,
              // a circle with a pebble in it; a pebble beside "about the size of
              // a carrot" reads as a carrot, and a wrong picture is worse than
              // no picture.
              accent: scheme.onSurfaceVariant,
              tint: const Color(0xFFF3F0F1),
              child: Row(
                children: [
                  SizeBullet(sizeEn: week.sizeEn),
                  const SizedBox(width: gapS),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          ar
                              ? 'بحجم ${week.size(lang)} تقريباً'
                              : 'About the size of ${week.size(lang)}',
                          style: theme.textTheme.bodyLarge,
                        ),
                        // The caveat belongs to the sentence, so it sits against
                        // it rather than at the foot of the block. The drawing
                        // is the subject, not a chart: it stands beside the line
                        // that says it is an illustration, so it cannot be read
                        // as a measurement on its own. In Arabic the row follows
                        // the page and the drawing ends up on the left.
                        const SizedBox(height: 2),
                        Text(
                          t('size_illustration', lang),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          field(t('week_tip', lang), week.tip(lang), scheme.primary,
              tint: scheme.primary.withValues(alpha: 0.045)),
          if (week.steps.isNotEmpty) ...[
            SectionLabel(t('week_steps', lang)),
            for (var s = 0; s < week.steps.length; s++)
              CheckboxListTile(
                contentPadding: const EdgeInsetsDirectional.only(start: 4),
                controlAffinity: ListTileControlAffinity.leading,
                value: state.isStepDone('w${index}s$s'),
                onChanged: (_) => state.toggleStep('w${index}s$s'),
                title: Text(
                  week.steps[s].title(lang),
                  style: const TextStyle(fontSize: 17, height: 1.4),
                ),
              ),
          ] else if (dating)
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(4, 16, 4, 0),
              child: Text(
                t('week_no_steps', lang),
                style: const TextStyle(fontSize: 17, height: 1.6),
              ),
            ),
          // The week in full. The surface above is the week at a glance, and
          // this is the depth behind it: one tap, and no card is between her
          // and the week she was reading. A week not yet
          // reached yet has no entry at all, rather than an empty one.
          if (week.cards.isNotEmpty)
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(0, gapM, 0, 0),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          WeekCardsPage(state: state, index: index),
                    ),
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(18, 16, 18, 16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                t('cards_entry', lang),
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${week.cards.length} '
                                '${t('cards_unit', lang)} · '
                                '${t('cards_entry_note', lang)}',
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        Icon(ar ? Icons.chevron_left : Icons.chevron_right),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          // The card used to print the disclaimer under the fields it showed.
          // The fields live here now, so the line that says what they are comes
          // with them rather than staying behind on a screen that no longer
          // shows them.
          const SizedBox(height: gapM),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: index > 0
                      ? () => Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (_) =>
                                  WeekPage(state: state, index: index - 1),
                            ),
                          )
                      : null,
                  icon: Icon(ar ? Icons.arrow_forward : Icons.arrow_back),
                  label: Text(t('prev_week', lang)),
                  style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  onPressed: index + 1 < spec.weeks.length
                      ? () => Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (_) =>
                                  WeekPage(state: state, index: index + 1),
                            ),
                          )
                      : null,
                  icon: Icon(ar ? Icons.arrow_back : Icons.arrow_forward),
                  label: Text(t('next_week', lang)),
                  style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52)),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 24, 4, 0),
            child: Text(
              spec.disclaimer(lang),
              style: theme.textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
