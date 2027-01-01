/// The mood checks: what they are, what they are not, and the route to help.
library;

import 'package:material_ui/material_ui.dart';

import '../../core/art/mood_line.dart';
import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import 'postpartum_strings.dart';
import 'pp_mood.dart';
import 'pp_widgets.dart';
import '../../core/clock.dart';

class PpMoodPage extends StatefulWidget {
  const PpMoodPage({super.key, required this.state});

  final AppState state;

  @override
  State<PpMoodPage> createState() => _PpMoodPageState();
}

class _PpMoodPageState extends State<PpMoodPage> {
  final PpMoodStore _store = PpMoodStore();
  List<PpMoodRecord> _records = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final records = await _store.load();
    if (!mounted) return;
    setState(() => _records = records);
  }

  Future<void> _start({required bool full, required String kind}) async {
    final result = await Navigator.of(context).push<PpMoodResult>(
      MaterialPageRoute<PpMoodResult>(
        builder: (_) => PpMoodCheckPage(
          state: widget.state,
          questions: full ? ppMoodCheck : ppMoodDaily,
          full: full,
        ),
      ),
    );
    if (result == null || !mounted) return;
    await _store.add(PpMoodRecord(
      at: appNow(),
      kind: kind,
      total: result.total,
      band: result.band,
      harm: result.harm,
    ));
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final theme = Theme.of(context);
    final last = _records.isEmpty ? null : _records.first;
    return Scaffold(
      appBar: AppBar(title: Text(pp('mood', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
        children: [
          Text(pp('mood_note', lang),
              style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  )),
          const SizedBox(height: gapM),
          // Named plainly, both of them, before any question is asked. A woman
          // who has heard these words from someone else can find herself here;
          // one who has not learns that they exist and are treatable.
          PpBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(pp('pnd_name', lang),
                    style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(
                  lang == 'ar'
                      ? 'شائع، وعلاجه ممكن. يبدأ في الحمل أو بعد الولادة أو حتى سنة بعدها.'
                      : 'Common, and treatable. It can begin in pregnancy, after the birth, or up to a year later.',
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: gapS),
                Text(pp('psychosis_name', lang),
                    style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(
                  lang == 'ar'
                      ? 'أندر بكثير، ويبدأ عادة في الأسبوعين الأولين. إنه طارئ طبي: اتصلي بالإسعاف.'
                      : 'Much rarer, and it usually starts in the first two weeks. It is a medical emergency: call an ambulance.',
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: gapS),
                Text(pp('call_gp', lang), style: theme.textTheme.bodySmall),
                Text(pp('call_111', lang), style: theme.textTheme.bodySmall),
                Text(pp('call_samaritans', lang), style: theme.textTheme.bodySmall),
                Text(pp('call_999', lang), style: theme.textTheme.bodySmall),
              ],
            ),
          ),
          SectionLabel(pp('mood_check_2w', lang)),
          FilledButton(
            onPressed: () => _start(full: true, kind: 'two_week'),
            child: Text(pp('start_check', lang)),
          ),
          const SizedBox(height: gapM),
          SectionLabel(pp('mood_check_6w', lang)),
          FilledButton(
            onPressed: () => _start(full: true, kind: 'six_week'),
            child: Text(pp('start_check', lang)),
          ),
          const SizedBox(height: gapM),
          SectionLabel(pp('mood_check_any', lang)),
          Text(pp('mood_check_any_note', lang), style: theme.textTheme.bodySmall),
          const SizedBox(height: gapS),
          FilledButton.tonal(
            onPressed: () => _start(full: false, kind: 'daily'),
            child: Text(pp('start_check', lang)),
          ),
          const SizedBox(height: gapM),
          // Her saved checks as marks, directly above the last one, so the
          // drawing sits with the record it draws. The lane comes from the band
          // the app already computed, never from the total: the six-question and
          // daily checks do not share a scale, so a total of 7 is "in the next
          // few days" on one and "today" on the other.
          if (_records.isNotEmpty) ...[
            MoodLine(
              marks: [
                for (final r in _records)
                  MoodMark(at: r.at, lane: moodLaneFor(r.band.name)),
              ],
              rtl: lang == 'ar',
              semanticsLabel: pp('mood_line_label', lang),
            ),
            const SizedBox(height: gapM),
          ],
          if (last != null)
            PpBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(pp('mood_last', lang), style: theme.textTheme.bodySmall),
                  Text(
                    readableDate(last.at, lang),
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  // What that check found, in the past tense and about the
                  // check rather than about her. The band names were written
                  // for the result screen, where "speak to someone today" is an
                  // instruction to someone who has just answered six questions;
                  // repeated in a record it becomes a permanent label, and a
                  // woman reading twelve of them should not be addressed by her
                  // own history.
                  //
                  // The total is deliberately not shown. The six-question checks
                  // run 0-18 with edges at 6 and 12 and the daily check 0-9 with
                  // edges at 3 and 6, so a total of 7 means "in the next few
                  // days" on one and "today" on the other, and a harm answer
                  // overrides the band without touching the total - a record can
                  // be total 0 with band today. A number that cannot be compared
                  // to the row above it, and that can contradict its own verdict,
                  // is not a number to put on a health record.
                  Text(
                    last.harm
                        ? pp('mood_band_harm_past', lang)
                        : switch (last.band) {
                            PpMoodBand.none => pp('mood_band_none_past', lang),
                            PpMoodBand.soon => pp('mood_band_soon_past', lang),
                            PpMoodBand.today => pp('mood_band_today_past', lang),
                          },
                    style: theme.textTheme.bodyLarge,
                  ),
                  Text(
                    switch (last.kind) {
                      'two_week' => pp('mood_check_2w_name', lang),
                      'six_week' => pp('mood_check_6w_name', lang),
                      _ => pp('mood_check_daily_name', lang),
                    },
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            )
          else
            Text(pp('mood_none_saved', lang), style: theme.textTheme.bodySmall),
          const SizedBox(height: gapS),
          Text(pp('mood_not_diagnosis', lang), style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}

/// One check, one question at a time.
class PpMoodCheckPage extends StatefulWidget {
  const PpMoodCheckPage({
    super.key,
    required this.state,
    required this.questions,
    required this.full,
  });

  final AppState state;
  final List<PpMoodQuestion> questions;
  final bool full;

  @override
  State<PpMoodCheckPage> createState() => _PpMoodCheckPageState();
}

class _PpMoodCheckPageState extends State<PpMoodCheckPage> {
  final List<int> _answers = [];
  PpMoodResult? _result;

  void _answer(int value) {
    setState(() {
      _answers.add(value);
      if (_answers.length == widget.questions.length) {
        _result = widget.full ? ppScoreMood(_answers) : ppScoreDailyMood(_answers);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final theme = Theme.of(context);
    final result = _result;
    if (result != null) {
      return Scaffold(
        appBar: AppBar(title: Text(pp('mood', lang))),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
          children: [
            PpBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(pp('mood_result', lang),
                      style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700)),
                  const SizedBox(height: gapS),
                  Text(
                    result.harm
                        ? pp('mood_harm', lang)
                        : switch (result.band) {
                            PpMoodBand.none => pp('mood_none', lang),
                            PpMoodBand.soon => pp('mood_soon', lang),
                            PpMoodBand.today => pp('mood_today', lang),
                          },
                    style: theme.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: gapS),
                  Text(pp('mood_not_diagnosis', lang),
                      style: theme.textTheme.bodySmall),
                ],
              ),
            ),
            if (result.band != PpMoodBand.none || result.harm)
              PpBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(pp('call_gp', lang), style: theme.textTheme.bodyLarge),
                    const SizedBox(height: 2),
                    Text(pp('call_111', lang), style: theme.textTheme.bodyLarge),
                    const SizedBox(height: 2),
                    Text(pp('call_samaritans', lang), style: theme.textTheme.bodyLarge),
                    const SizedBox(height: 2),
                    Text(pp('call_999', lang), style: theme.textTheme.bodyLarge),
                    const SizedBox(height: gapS),
                    // This sentence stays here on purpose, and it is not the
                    // same case as the danger page, which asks the country
                    // table and prints nothing for a reader in the UK. The
                    // numbers on THIS page are still England's: NHS 111 and the
                    // Samaritans' 116 123 are written as England's, so a reader
                    // elsewhere still needs to be told so. It goes when the
                    // care-route pass reaches this page and the two numbers
                    // resolve like the emergency one does. Do not delete it
                    // before then: a page that prints 111 and says nothing is
                    // worse than one that admits it.
                    Text(pp('outside_england', lang), style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(result),
              child: Text(t('save', lang)),
            ),
          ],
        ),
      );
    }

    final index = _answers.length;
    final question = widget.questions[index];
    return Scaffold(
      appBar: AppBar(title: Text('${index + 1} ${pp('of_word', lang)} ${widget.questions.length}')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
        children: [
          Text(question.text(lang), style: theme.textTheme.headlineSmall),
          const SizedBox(height: gapM),
          for (var value = 0; value < 4; value++) ...[
            Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => _answer(value),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Text(
                    pp('answer_$value', lang),
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
              ),
            ),
            const SizedBox(height: gapS),
          ],
        ],
      ),
    );
  }
}
