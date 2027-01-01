import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import '../../spec.dart';
import '../signature/gestation.dart';
import '../week/week_page.dart';
import '../../core/clock.dart';

/// The whole plan in one list, in the order it happens: the pregnancy weeks
/// counted from the due date, then the twelve recovery weeks counted from the
/// birth date. Two phases, one list, because the record does not start again
/// when the baby arrives and neither should the screen.
class ProgramPage extends StatelessWidget {
  const ProgramPage({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final ar = lang == 'ar';
    final weeksDone = _weeksDone();
    final current = _currentIndex();

    return Scaffold(
      appBar: AppBar(title: Text(t('programme', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          // "0 / 84" reorders to "84 / 0" in a right-to-left
                          // line, so Arabic gets the word instead of the slash.
                          // The denominator is the week, not the plan. "0 / 155"
                          // on the first day reads as homework she is already
                          // behind on, and by the middle of the pregnancy the
                          // number has stopped meaning anything at all. How
                          // many of the 42 weeks she has finished is a number
                          // that keeps its meaning.
                          ar
                              ? '${lat(weeksDone)} من 42 ${t('weeks_word', lang)}'
                              : '${lat(weeksDone)} / 42 ${t('weeks_word', lang)}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      Flexible(child: Pill(percentLabel(percentOf(weeksDone, 42)))),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ProgressLine(value: (weeksDone / 42).clamp(0.0, 1.0)),
                ],
              ),
            ),
          ),
          for (var w = 0; w < spec.weeks.length; w++) ...[
            // One label per phase, printed where the phase starts, so the list
            // says out loud where pregnancy ends and recovery begins.
            if (_startsPhase(w)) ...[
              const SizedBox(height: 18),
              SectionLabel(spec.weeks[w].phase == WeekPhase.afterBirth
                  ? (ar ? 'بعد الولادة' : 'After the birth')
                  : (ar ? 'أثناء الحمل' : 'Pregnancy')),
              // Said once, where the pregnancy weeks begin, rather than beside
              // every row: the sizes below are illustrations and the list has to
              // say so before the first one is read.
              if (spec.weeks[w].phase == WeekPhase.pregnancy)
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(4, 6, 4, 0),
                  child: Text(
                    t('size_illustration', lang),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
            ],
            const SizedBox(height: 14),
            InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => WeekPage(state: state, index: w),
                ),
              ),
              child: Card(
              // The week she is in now is marked in the list, so the plan opens
              // on where she is rather than on week one of the pregnancy.
              shape: w == current
                  ? RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: Theme.of(context).colorScheme.primary,
                        width: 2,
                      ),
                    )
                  : null,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                      // The title already names the week ("Week 6: the heart
                      // is beating"), so a section label above it printed the
                      // week twice.
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(spec.weeks[w].title(lang),
                                style: Theme.of(context).textTheme.titleMedium),
                          ),
                          if (w == current)
                            Padding(
                              padding: const EdgeInsetsDirectional.only(start: 8),
                              child: Pill(ar ? 'هذا الأسبوع' : 'this week'),
                            ),
                        ],
                      ),
                    ),
                    if (spec.weeks[w].size(lang).isNotEmpty)
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 2),
                        child: Text(
                          ar
                              ? 'بحجم ${spec.weeks[w].size(lang)} تقريباً'
                              : 'About the size of ${spec.weeks[w].size(lang)}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    for (var s = 0; s < spec.weeks[w].steps.length; s++)
                      CheckboxListTile(
                        value: state.isStepDone('w${w}s$s'),
                        onChanged: (_) => state.toggleStep('w${w}s$s'),
                        controlAffinity: ListTileControlAffinity.leading,
                        title: Text(
                          spec.weeks[w].steps[s].title(lang),
                          style: const TextStyle(fontSize: 15),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            ),
          ],
        ],
      ),
    );
  }

  /// How many of the 42 pregnancy weeks have every step ticked.
  int _weeksDone() {
    var done = 0;
    for (var w = 0; w < spec.weeks.length; w++) {
      final week = spec.weeks[w];
      if (week.phase != WeekPhase.pregnancy || week.steps.isEmpty) continue;
      var all = true;
      for (var s = 0; s < week.steps.length; s++) {
        if (!state.isStepDone('w${w}s$s')) all = false;
      }
      if (all) done++;
    }
    return done;
  }

  /// True when [w] is the first week of its phase.
  bool _startsPhase(int w) =>
      w == 0 || spec.weeks[w].phase != spec.weeks[w - 1].phase;

  /// The index of the week the person is in now, or -1 when no date is set.
  ///
  /// Both halves read their own date: the due date while she is pregnant, the
  /// birth date afterwards. Without this the list marked week one as "this
  /// week" for everybody, which is wrong in both halves.
  int _currentIndex() {
    final now = appNow();
    final birth = state.dateFlag(kBirthDateKey);
    if (birth != null) {
      final week = recoveryWeekFor(daysSinceBirth(birthDate: birth, now: now));
      return recoveryIndexFor(spec.weeks, week);
    }
    final due = state.dateFlag(kDueDateKey);
    if (due != null) {
      final weeks = weeksPregnant(dueDate: due, now: now);
      return pregnancyIndexFor(spec.weeks, planWeekFor(weeks));
    }
    return -1;
  }
}
