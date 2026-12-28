import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import '../../spec.dart';
import 'threeam_content.dart';
import 'threeam_entry_page.dart';
import '../../core/region/country.dart';
import 'threeam_model.dart';
import 'threeam_page.dart';
import 'threeam_strings.dart';

/// The route names and the widgets another lane wires.
///
/// Three other lanes are in this repository, so nothing here edits
/// `lib/app.dart` or the home screen. The feature exports a name, a builder
/// that turns a route into a page, and a tile that opens it: the landing lane
/// adds one line to the route switch and drops the tile where it belongs.

/// The index of questions.
const String threeAmRoute = '/threeam';

/// One entry, by its stable id.
String threeAmEntryRoute(String id) => '$threeAmRoute/$id';

/// The page for [settings], or null when the route is not one of ours.
///
/// Shaped for `onGenerateRoute`, which returns null for an unknown name and
/// lets the framework handle it:
///
///   onGenerateRoute: (settings) =>
///       threeAmRouteFor(settings, state) ?? theAppOwnSwitch(settings)
Route<dynamic>? threeAmRouteFor(RouteSettings settings, AppState state) {
  final name = settings.name;
  if (name == null) return null;
  if (name == threeAmRoute) {
    return MaterialPageRoute<void>(
      builder: (_) => ThreeAmPage(state: state),
      settings: settings,
    );
  }
  final prefix = '$threeAmRoute/';
  if (name.startsWith(prefix)) {
    final id = name.substring(prefix.length);
    final entry = threeAmEntryById(id);
    // An id that is not in the list is not a page. Returning null leaves the
    // framework's own handling rather than a blank screen at 3am.
    if (entry == null) return null;
    return MaterialPageRoute<void>(
      builder: (_) => ThreeAmEntryPage(state: state, entry: entry),
      settings: settings,
    );
  }
  return null;
}

/// The number to call, on every screen of this feature and not behind a tap.
///
/// In the UK, two targets both one press away: 999 for an emergency and 111
/// when she is not sure. The app's guidance is England's, so a woman outside it
/// gets her own emergency number on the one button, and the line underneath says
/// in the same breath that the advice is the NHS's. A country with no checked
/// number gets no button at all, because a button that dials a number nobody
/// answers is worse than a sentence.
class ThreeAmEmergencyStrip extends StatelessWidget {
  const ThreeAmEmergencyStrip({
    super.key,
    required this.lang,
    this.countryCode,
    this.numbers = appEmergency,
  });

  final String lang;
  /// Where she will give birth, from the app's country setting. In the UK the
  /// strip is unchanged; anywhere else the buttons carry her own number, and
  /// where no number has been verified there is no button at all - a button
  /// that dials a number which does not answer is worse than a sentence.
  final String? countryCode;
  final EmergencyNumbers numbers;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final alert = theme.colorScheme.error;
    final uk = countryCode == null || countryCode!.toUpperCase() == 'GB';
    final emergency = uk ? numbers.emergency : emergencyNumber(countryCode);
    final urgent = uk ? numbers.urgent : null;
    return Container(
      width: double.infinity,
      color: alert.withValues(alpha: 0.07),
      padding: const EdgeInsetsDirectional.fromSTEB(18, 12, 18, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (emergency != null)
            Row(
              children: [
                Expanded(
                  child: _DialButton(
                    label: '${ta('emergency_label', lang)} $emergency',
                    number: emergency,
                    filled: true,
                    tone: alert,
                  ),
                ),
                if (urgent != null) ...[
                  const SizedBox(width: gapS),
                  Expanded(
                    child: _DialButton(
                      label: '${ta('urgent_label', lang)} $urgent',
                      number: urgent,
                      filled: false,
                      tone: alert,
                    ),
                  ),
                ],
              ],
            ),
          const SizedBox(height: 6),
          Text(
            numbersNotice(lang, countryCode) ??
                '${numbers.country(lang)} · ${ta('emergency_elsewhere', lang)}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// One number, as a button rather than as text: at 3am a number she has to
/// retype into a dialler is a number she may mistype.
class _DialButton extends StatelessWidget {
  const _DialButton({
    required this.label,
    required this.number,
    required this.filled,
    required this.tone,
  });

  final String label;
  final String number;
  final bool filled;
  final Color tone;

  Future<void> _dial() async {
    final uri = Uri(scheme: 'tel', path: number);
    // A device with no dialler (a tablet, a test) simply does nothing: the
    // number is still on the screen beside the button.
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (_) {
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w700,
      color: filled ? Colors.white : tone,
    );
    final padding = const EdgeInsets.symmetric(vertical: 10, horizontal: 12);
    // The emergency button is painted rather than themed. The app's button
    // theme lays the primary colour's gloss over every filled button, which
    // turned the 999 button the same teal as the rest of the app: the one
    // control on the screen that must never be mistaken for an ordinary button
    // was wearing the app's ordinary colour.
    return Semantics(
      button: true,
      label: label,
      child: filled
          ? Material(
              color: tone,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                onTap: _dial,
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  constraints: const BoxConstraints(minHeight: 44),
                  alignment: Alignment.center,
                  padding: padding,
                  child: Text(label, style: style, textAlign: TextAlign.center),
                ),
              ),
            )
          : OutlinedButton(
              onPressed: _dial,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
                padding: padding,
                side: BorderSide(color: tone.withValues(alpha: 0.5)),
              ),
              child: Text(label, style: style, textAlign: TextAlign.center),
            ),
    );
  }
}

/// A short list of sentences as the inside of a block: one line, one gap.
///
/// The owner's rule is that text past a few lines splits, so an answer is
/// stored as lines and drawn as lines. Nothing here decides how long a line is;
/// the content test does.
class ThreeAmLines extends StatelessWidget {
  const ThreeAmLines(this.lines, {super.key, this.style});

  final List<String> lines;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final effective = style ?? Theme.of(context).textTheme.bodyLarge;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < lines.length; i++) ...[
          if (i > 0) const SizedBox(height: gapS),
          Text(lines[i], style: effective),
        ],
      ],
    );
  }
}

/// The entry's third answer: when to call.
///
/// The level is written above the sentences, so the one thing she needs first
/// is the first thing she reads. Where the app already has a danger card for
/// this ground, the card's own title and body follow, read from
/// `spec.redFlags` rather than copied: one rule, one place, and the two screens
/// cannot drift apart.
class ThreeAmCallBlock extends StatelessWidget {
  const ThreeAmCallBlock({
    super.key,
    required this.entry,
    required this.lang,
    this.flag,
  });

  final ThreeAmEntry entry;
  final String lang;

  /// The danger card this entry points at, already looked up.
  final Item? flag;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final alert = theme.colorScheme.error;
    final level = entry.level;
    final card = flag;
    // One urgency level per screen, and this is where it lives: the heading
    // names the question, the first line inside answers it, and nothing below
    // repeats a different answer.
    //
    // A reused card states its own urgency in its own sentence. When that
    // agrees with the entry the card is printed in full, because then it is the
    // same rule said twice by the same app and it costs her nothing. When it
    // does not agree, the card is not printed on this screen at all: not
    // softened, not named, and never explained. A screen that told her the app
    // held a second, softer card and that "the answer here is the one above"
    // would be handing a frightened woman the app's own disagreement to hold at
    // 3am. The card keeps its full wording everywhere it stands on its own.
    final cardLevel = entry.cardLevel;
    final showCard = card != null &&
        (cardLevel == null || callLevelRank(cardLevel) >= callLevelRank(level)) &&
        cardLevel == level;
    return TintBlock(
      label: ta('block_call', lang),
      accent: alert,
      tint: alert.withValues(alpha: 0.06),
      labelStyle: theme.textTheme.titleMedium,
      // Only the emergency level carries the mark. The mark is how a block says
      // it cannot wait; giving it to every block would take that away.
      mark: level == CallLevel.emergency,
      markGutter: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _levelLabel(level, lang),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: alert,
            ),
          ),
          const SizedBox(height: gapS),
          ThreeAmLines(entry.call(lang), style: theme.textTheme.bodyLarge),
          if (showCard) ...[
            const SizedBox(height: gapM),
            Divider(color: alert.withValues(alpha: 0.25), height: 1),
            const SizedBox(height: gapM),
            Text(
              card.title(lang),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: alert,
              ),
            ),
            const SizedBox(height: 6),
            Text(card.body(lang), style: theme.textTheme.bodyLarge),
          ],
        ],
      ),
    );
  }
}

String _levelLabel(CallLevel level, String lang) => switch (level) {
      CallLevel.emergency => ta('level_emergency', lang),
      CallLevel.maternityNow => ta('level_maternity', lang),
      CallLevel.today => ta('level_today', lang),
      CallLevel.nextVisit => ta('level_next', lang),
    };

/// Where an entry came from and when it was read there.
///
/// Two lines on purpose, the same as a week card: the body it came from, then
/// the day it was read. On one line the date breaks after a stray word in
/// Arabic and after the year in English, which reads as a mistake.
class ThreeAmSourceLine extends StatelessWidget {
  const ThreeAmSourceLine({super.key, required this.entry, required this.lang});

  final ThreeAmEntry entry;
  final String lang;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.bodySmall;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(sourceLabel(entry.source, lang), style: style),
        if (entry.alsoSource != null)
          Text(sourceLabel(entry.alsoSource!, lang), style: style),
        Text(
          '${ta('checked', lang)} ${entry.checked(lang)}',
          style: style?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

/// A tile the landing lane can drop on the home screen.
///
/// One line about what it is and what it gives her, and a tap. It opens the
/// index rather than a question, because at 3am the app does not know which
/// question she has.
class ThreeAmTile extends StatelessWidget {
  const ThreeAmTile({super.key, required this.state, this.onOpen});

  final AppState state;

  /// Overrides the tap, for a screen that already has a navigator of its own
  /// (a test, or a page opened from somewhere unexpected).
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final theme = Theme.of(context);
    // The section's own night accent, the colour the entry pages use for the
    // tonight block. It was the emergency red, which told her the room was on
    // fire before she opened the door, and spent the one colour that has to
    // still mean something at the call block two taps later. Red belongs to
    // the call block's line and the 999 button, and nowhere else.
    final night = theme.colorScheme.tertiary;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen ??
            () => Navigator.of(context).pushNamed(threeAmRoute),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 18, 16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: night.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.nightlight_round, color: night),
              ),
              const SizedBox(width: gapM),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ta('tile_title', lang),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      ta('tile_body', lang),
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: gapS),
              Icon(Icons.chevron_right, color: theme.colorScheme.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}
