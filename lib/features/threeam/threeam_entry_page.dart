import 'package:material_ui/material_ui.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import 'threeam_model.dart';
import 'threeam_strings.dart';
import 'threeam_widgets.dart';

/// One question, and the three answers, in the order the promise was made.
///
/// What it usually is, what to do tonight, when to call. Nothing is generated
/// and nothing is guessed: each block is the words written for this entry from
/// the page named at the foot of it, and the third block carries the app's own
/// danger card where one already covers the ground.
///
/// It never diagnoses and it never reassures past the source. Where the honest
/// answer is that nobody can tell without examining her, the answer on the
/// screen is to call, and it says so in those words.
class ThreeAmEntryPage extends StatelessWidget {
  const ThreeAmEntryPage({super.key, required this.state, required this.entry});

  final AppState state;
  final ThreeAmEntry entry;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final theme = Theme.of(context);
    final flag = entry.redFlag == null ? null : redFlagFor(entry.redFlag!);

    return Scaffold(
      // A page that is read, so it gets the white reading surface the week page
      // has, rather than the tinted browsing one.
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text(ta('title', lang))),
      body: Column(
        children: [
          ThreeAmEmergencyStrip(lang: lang, countryCode: state.country),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, gapM, 24, 40),
              children: [
                // The question is the page's heading. It is the one thing she
                // recognises at 3am, so it is the first thing on the page.
                BalancedHeading(
                  entry.question(lang),
                  style: theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: gapM),
                TintBlock(
                  label: ta('block_usually', lang),
                  accent: theme.colorScheme.primary,
                  child: ThreeAmLines(
                    entry.usually(lang),
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
                TintBlock(
                  label: ta('block_tonight', lang),
                  accent: theme.colorScheme.tertiary,
                  child: ThreeAmLines(
                    entry.tonight(lang),
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
                ThreeAmCallBlock(entry: entry, lang: lang, flag: flag),
                const SizedBox(height: gapS),
                ThreeAmSourceLine(entry: entry, lang: lang),
                const SizedBox(height: gapL),
                Text(
                  ta('not_diagnosis', lang),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: gapM),
                // Back to the list, said as a sentence rather than an arrow:
                // the app bar's back arrow is there too, but a person who has
                // scrolled to the foot should not have to hunt for it.
                TextButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                  child: Text(ta('all_questions', lang)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
