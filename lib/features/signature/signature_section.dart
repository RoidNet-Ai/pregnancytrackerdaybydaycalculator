import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import 'gestation.dart';
import '../../core/art/figures.dart';
import '../../core/art/motion.dart';
import '../week/week_page.dart';

/// Where the person is, from the one date the app needs.
///
/// A pregnancy app that asks the person to count weeks is not doing its job, so
/// the due date is entered once and every screen reads [weeksPregnant]. The
/// plan does not end at the birth: the twelve recovery weeks follow it, and
/// they are counted from the birth date. Until that date is set, a person past
/// her due date is asked for it instead of being left on a card that only says
/// "past due"; once it is set, the card counts the recovery weeks and stops
/// talking about a due date that no longer means anything.
class SignatureSection extends StatefulWidget {
  const SignatureSection({super.key, required this.state});

  final AppState state;

  @override
  State<SignatureSection> createState() => _SignatureSectionState();
}

class _SignatureSectionState extends State<SignatureSection> {

  Future<void> _pickDueDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: widget.state.dateFlag(kDueDateKey) ?? now.add(const Duration(days: 200)),
      firstDate: now.subtract(const Duration(days: 30)),
      lastDate: now.add(const Duration(days: 320)),
    );
    if (picked != null) {
      await widget.state.setDateFlag(kDueDateKey, picked);
      if (mounted) setState(() {});
    }
  }

  /// The other way in. Someone who knows the first day of her last period has
  /// a due date already, and this is the way the app that came before this one
  /// started, so it is not a new question for the people who already use it.
  Future<void> _pickLastPeriod() async {
    final picked = await _pickPastDate(daysBack: 60, window: 300);
    if (picked == null || !mounted) return;
    final cycle = await _askCycleLength();
    await widget.state
        .setDateFlag(kDueDateKey, dueDateFromLastPeriod(picked, cycleLength: cycle));
    if (mounted) setState(() {});
  }

  /// Conception, for a person who knows the day rather than the period.
  Future<void> _pickConceptionDate() async {
    final picked = await _pickPastDate(daysBack: 100, window: 300);
    if (picked == null) return;
    await widget.state.setDateFlag(kDueDateKey, dueDateFromConception(picked));
    if (mounted) setState(() {});
  }

  /// An IVF transfer, which is day 3 or day 5 and is not the same date as
  /// conception. Asked once, then the date.
  Future<void> _pickTransferDate() async {
    final ar = widget.state.lang == 'ar';
    final embryoDay = await showDialog<int>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(ar ? 'يوم نقل الجنين' : 'Which transfer day?'),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.of(context).pop(3),
            child: Text(ar ? 'اليوم الثالث' : 'Day 3'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.of(context).pop(5),
            child: Text(ar ? 'اليوم الخامس' : 'Day 5'),
          ),
        ],
      ),
    );
    if (embryoDay == null || !mounted) return;
    final picked = await _pickPastDate(daysBack: 100, window: 300);
    if (picked == null) return;
    await widget.state
        .setDateFlag(kDueDateKey, dueDateFromTransfer(picked, embryoDay: embryoDay));
    if (mounted) setState(() {});
  }

  Future<DateTime?> _pickPastDate({required int daysBack, required int window}) {
    final now = DateTime.now();
    return showDatePicker(
      context: context,
      initialDate: now.subtract(Duration(days: daysBack)),
      firstDate: now.subtract(Duration(days: window)),
      lastDate: now,
    );
  }

  /// Her cycle, asked once. 28 is offered as the answer and as the way out,
  /// because 28 is what the 280-day rule already assumes: a person who does not
  /// know her cycle loses nothing by leaving it.
  Future<int> _askCycleLength() async {
    final ar = widget.state.lang == 'ar';
    var selected = 28;
    final picked = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(ar ? 'طول الدورة' : 'Cycle length'),
        content: StatefulBuilder(
          builder: (context, setDialogState) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ar
                    ? 'من أول يوم في الدورة إلى أول يوم في الدورة التالية. إن لم تكوني متأكدة اتركيها 28.'
                    : 'From the first day of one period to the first day of the next. If you are not sure, leave it at 28.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 8),
              DropdownButton<int>(
                value: selected,
                isExpanded: true,
                items: [
                  for (var day = 20; day <= 45; day++)
                    DropdownMenuItem(
                      value: day,
                      child: Text('${lat(day)} ${ar ? 'يوماً' : 'days'}'),
                    ),
                ],
                onChanged: (value) =>
                    setDialogState(() => selected = value ?? 28),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(28),
            child: Text(ar ? 'لست متأكدة (28)' : 'Not sure (28)'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(selected),
            child: Text(ar ? 'متابعة' : 'Continue'),
          ),
        ],
      ),
    );
    return picked ?? 28;
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    final due = widget.state.dateFlag(kDueDateKey);
    // A birth can be a long way before the due date, and the date picker needs
    // a floor that is wide enough for a premature birth and still narrow enough
    // to be usable.
    final earliest = due != null && due.subtract(const Duration(days: 140)).isBefore(now)
        ? due.subtract(const Duration(days: 140))
        : now.subtract(const Duration(days: 140));
    final picked = await showDatePicker(
      context: context,
      initialDate: widget.state.dateFlag(kBirthDateKey) ?? now,
      firstDate: earliest,
      lastDate: now,
    );
    if (picked != null) {
      await widget.state.setDateFlag(kBirthDateKey, picked);
      if (mounted) setState(() {});
    }
  }

  Future<void> _clearBirthDate() async {
    await widget.state.clearFlag(kBirthDateKey);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final now = DateTime.now();
    final birth = state.dateFlag(kBirthDateKey);
    if (birth != null) return _recovery(context, birth, now);
    final due = state.dateFlag(kDueDateKey);
    if (due != null) return _pregnancy(context, due, now);
    return _noDateYet(context);
  }

  /// Nothing entered yet: the due date is the one the app asks for first,
  /// because most people meet this app while they are pregnant.
  Widget _noDateYet(BuildContext context) {
    final ar = widget.state.lang == 'ar';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ar ? 'متى موعد الولادة؟' : 'When is your due date?',
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          ar
              ? 'أدخلي الموعد مرة واحدة، وسيحسب التطبيق أسبوعك وأيامك المتبقية ويفتح لك محتوى هذا الأسبوع بدل أن تعدي بنفسك.'
              : 'Enter it once and the app works out your week, the days left, and this week\'s content, instead of leaving you to count.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 8),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: FilledButton.tonal(
            onPressed: _pickDueDate,
            child: Text(ar ? 'اختاري الموعد' : 'Set the date'),
          ),
        ),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton(
            onPressed: _pickLastPeriod,
            child: Text(ar
                ? 'أعرف أول يوم من آخر دورة'
                : 'I know the first day of my last period'),
          ),
        ),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton(
            onPressed: _pickConceptionDate,
            child: Text(ar ? 'أعرف تاريخ الحمل' : 'I know the conception date'),
          ),
        ),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton(
            onPressed: _pickTransferDate,
            child: Text(ar
                ? 'حمل عن طريق أطفال الأنابيب'
                : 'It was an IVF transfer'),
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 4),
          child: Text(
            ar
                ? 'من ذلك اليوم يُحسب موعد الولادة: 280 يوماً بعده، وهي القاعدة نفسها التي يعدّ بها باقي التطبيق.'
                : 'The due date is 280 days after that day, which is the rule the rest of the app counts with.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton(
            onPressed: _pickBirthDate,
            child: Text(ar
                ? 'ولدت بالفعل؟ أدخلي تاريخ الولادة'
                : 'Already had the baby? Enter the birth date'),
          ),
        ),
      ],
    );
  }

  Widget _pregnancy(BuildContext context, DateTime due, DateTime now) {
    final lang = widget.state.lang;
    final ar = lang == 'ar';
    final scheme = Theme.of(context).colorScheme;

    final weeks = weeksPregnant(dueDate: due, now: now);
    final days = daysToDue(dueDate: due, now: now);
    final planWeek = planWeekFor(weeks);
    final index = pregnancyIndexFor(spec.weeks, planWeek);
    final weekEntry = spec.weeks.isEmpty ? null : spec.weeks[index];
    final overdue = days < 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // The week, drawn. One card carries the number, the arc and what is
        // left of the forty-two weeks, because a person opening this app wants
        // to know which week she is in before anything else, and a bar with
        // "start" and "week 40" under it answered a question she did not ask.
        SizedBox(
          // The panel sizes to what is in it. At 200% the number, the label
          // and the pill need 226, and the path is gone, so the box closes up
          // around the words instead of keeping the drawing's height as a hole
          // in the middle of the card.
          height: MediaQuery.textScalerOf(context).scale(14) / 14 > 1.3
              ? 162 + 38 * MediaQuery.textScalerOf(context).scale(14) / 14
              : 190,
          child: Stack(
            children: [
              Positioned.fill(
                // The forty-two weeks as a path she is walking, drawn and
                // moving: the marker on the week she is in breathes, and
                // nothing else does, so the card has one thing to look at.
                //
                // At a large text scale the path steps aside. The number, the
                // word beside it and the pill then fill the panel, and dots
                // behind the word "weeks" are a smudge rather than a drawing.
                // The card keeps its tint, so it still belongs to the page.
                child: MediaQuery.textScalerOf(context).scale(14) / 14 > 1.3
                    ? DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(26),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              scheme.primary.withValues(alpha: 0.15),
                              scheme.primary.withValues(alpha: 0.02),
                            ],
                          ),
                        ),
                      )
                    : Transform.flip(
                        // Flipped as a widget, not inside the painter: the
                        // painter is rebuilt per frame and a cached layer kept
                        // the unflipped picture, which put the sun behind the
                        // week number on the Arabic card. Flipping here flips
                        // whatever is painted.
                        flipX: ar,
                        child: DrawnArt(
                          settle: 0.5,
                          period: const Duration(seconds: 8),
                          build: (t) => JourneyFigure(
                            t: t,
                            week: planWeek,
                            primary: scheme.primary,
                            surface: scheme.surface,
                          ),
                        ),
                      ),
              ),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 18, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        (overdue
                                ? (ar ? 'تجاوزتِ الموعد' : 'PAST YOUR DATE')
                                : (ar ? 'أنتِ في' : 'YOU ARE IN'))
                            .toUpperCase(),
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              letterSpacing: 1.4,
                              fontWeight: FontWeight.w700,
                              color: scheme.primary,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            lat(weeks.clamp(0, 42)),
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(
                                  fontSize: 52,
                                  height: 1,
                                  color: scheme.primary,
                                ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            ar ? 'أسبوع' : (weeks == 1 ? 'week' : 'weeks'),
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsetsDirectional.fromSTEB(12, 6, 12, 6),
                        decoration: BoxDecoration(
                          // Opaque, in the panel's own tint. It was 80% white
                          // and the path's first dots showed through it, which
                          // reads as a printing fault rather than a decision.
                          color: Color.alphaBlend(
                            scheme.primary.withValues(alpha: 0.06),
                            Colors.white,
                          ),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          overdue
                              ? (ar
                                  ? 'الموعد فات بـ ${lat(-days)} يوماً'
                                  : '${lat(-days)} days past your due date')
                              : (ar
                                  ? '${lat(days)} يوماً متبقياً'
                                  : '${lat(days)} days to go'),
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        if (weekEntry != null) ...[
          const SizedBox(height: 12),
          // Tapping the card opens the week: all six fields, the size note and
          // the steps, on a page of their own. The card keeps the title, the
          // illustration and the next step, because that is the glance; the
          // page is where the week is actually written down.
          InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => WeekPage(state: widget.state, index: index),
              ),
            ),
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Two even lines rather than a long line and one orphaned
              // word, which is what the Arabic titles did.
              BalancedHeading(
                weekEntry.title(lang),
                style: Theme.of(context).textTheme.titleLarge,
              ),
              // Three registers in this card, not four: the title, one
              // subordinate line, and the body. The size and the caveat about
              // the size are the same thought, so they share a line while there
              // is no drawing. When there is one, the sentence and the caveat
              // take two lines beside it rather than wrapping round it: the
              // drawing is 88 points and a paragraph threaded through that gap
              // is the uncomfortable line he could not name.
              if (weekEntry.size(lang).isNotEmpty) ...[
                const SizedBox(height: gapS),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: sizeArtAsset(weekEntry.sizeEn) == null
                          ? Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: ar
                                        ? 'بحجم ${weekEntry.size(lang)} تقريباً'
                                        : 'About the size of ${weekEntry.size(lang)}',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600),
                                  ),
                                  // One register, two weights: the fact, then
                                  // the caveat that belongs to it, separated
                                  // rather than run together into a sentence
                                  // neither of them says.
                                  TextSpan(
                                      text:
                                          ' \u00b7 ${t('size_illustration', lang)}'),
                                ],
                              ),
                              textAlign: TextAlign.start,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: scheme.onSurfaceVariant),
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  ar
                                      ? 'بحجم ${weekEntry.size(lang)} تقريباً'
                                      : 'About the size of ${weekEntry.size(lang)}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: scheme.onSurfaceVariant,
                                      ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  t('size_illustration', lang),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                          color: scheme.onSurfaceVariant),
                                ),
                              ],
                            ),
                    ),
                    if (sizeArtAsset(weekEntry.sizeEn) case final art?) ...[
                      const SizedBox(width: gapS),
                      Image.asset(art, width: 88, height: 88),
                    ],
                  ],
                ),
              ],
              if (weekEntry.steps.isNotEmpty) ...[
                const SizedBox(height: gapS),
                Text(
                  weekEntry.steps.first.title(lang),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ],
          ),
          ),
        ],
        if (overdue) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: scheme.errorContainer.withValues(alpha: 0.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ar
                      ? 'بعد الموعد: اتصلي بالقابلة أو وحدة الولادة لمراجعة موعدك، ولا تنتظري. راقبي حركة الجنين يومياً.'
                      : 'Past the due date: call your midwife or maternity unit to review your dates, and do not wait. Keep noting your baby\'s movements every day.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 6),
                Text(
                  ar
                      ? 'وإذا وُلد الطفل، أدخلي تاريخ الولادة لتبدأ أسابيع التعافي الاثنا عشر في الخطة نفسها.'
                      : 'If the baby has arrived, enter the birth date and the twelve recovery weeks start in this same plan.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 12),
        // The birth can come before the due date, so the way into the recovery
        // half cannot live inside the "past due" box: it is offered on every
        // pregnancy card. It is a row of two buttons in a frame, not two links
        // at the end of the card: a link that floats there reads as text, and a
        // person does not know it is the way to change her own dates.
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: scheme.primary.withValues(alpha: 0.18)),
          ),
          child: IntrinsicHeight(
            child: Row(
              children: [
                // The two actions do not get half the row each: the left one
                // is two short words and the right one is a sentence, and an
                // even split made the sentence wrap to three lines while the
                // other sat in two.
                Expanded(
                  flex: 4,
                  child: TextButton(
                    onPressed: _pickDueDate,
                    style: TextButton.styleFrom(
                      minimumSize: const Size(0, 56),
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      shape: const RoundedRectangleBorder(),
                    ),
                    child: Text(
                      ar ? 'تغيير الموعد' : 'Change date',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 15, height: 1.35),
                    ),
                  ),
                ),
                VerticalDivider(
                  width: 1,
                  thickness: 1,
                  color: scheme.primary.withValues(alpha: 0.18),
                ),
                Expanded(
                  flex: 6,
                  child: TextButton(
                    onPressed: _pickBirthDate,
                    style: TextButton.styleFrom(
                      minimumSize: const Size(0, 56),
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      shape: const RoundedRectangleBorder(),
                    ),
                    child: Text(
                      // Short on purpose: this button is the one a mother taps
                      // in the first hour after birth, and the long label it
                      // used to carry touched both edges of its half.
                      ar ? 'وصل المولود؟' : 'Baby has arrived?',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 15, height: 1.35),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _recovery(BuildContext context, DateTime birth, DateTime now) {
    final lang = widget.state.lang;
    final ar = lang == 'ar';
    final scheme = Theme.of(context).colorScheme;

    final days = daysSinceBirth(birthDate: birth, now: now);
    final week = recoveryWeekFor(days);
    final index = recoveryIndexFor(spec.weeks, week);
    final weekEntry = index >= 0 ? spec.weeks[index] : null;
    final finished = days >= 84;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                finished
                    ? (ar
                        ? 'أكملتِ أسابيع التعافي الاثني عشر'
                        : 'Your twelve recovery weeks are complete')
                    : (ar
                        ? 'أنتِ في أسبوع التعافي ${lat(week)}'
                        : 'You are in recovery week ${lat(week)}'),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            Flexible(
              child: Pill(ar
                  ? 'اليوم ${lat(days + 1)} بعد الولادة'
                  : 'day ${lat(days + 1)} after the birth'),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: (week / 12).clamp(0.0, 1.0),
            minHeight: 10,
            backgroundColor: scheme.surfaceContainerHighest,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(ar ? 'الولادة' : 'the birth',
                style: Theme.of(context).textTheme.bodySmall),
            Text(ar ? 'الأسبوع 12' : 'week 12',
                style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
        if (weekEntry != null) ...[
          const SizedBox(height: 12),
          // Tapping the card opens the week: all six fields, the size note and
          // the steps, on a page of their own. The card keeps the title, the
          // illustration and the next step, because that is the glance; the
          // page is where the week is actually written down.
          InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => WeekPage(state: widget.state, index: index),
              ),
            ),
            child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: scheme.primary.withValues(alpha: 0.07),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  weekEntry.title(lang),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                if (weekEntry.steps.isNotEmpty)
                  Text(
                    weekEntry.steps.first.title(lang),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
              ],
            ),
          ),
          ),
        ],
        if (finished) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: scheme.primary.withValues(alpha: 0.07),
            ),
            child: Text(
              ar
                  ? 'الأسابيع الاثنا عشر انتهت. سجلك يبقى هنا، ويمكنك مراجعته مع الطبيبة في أي وقت.'
                  : 'The twelve weeks are over. Your record stays here, and you can go through it with your doctor at any time.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
        const SizedBox(height: 8),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: Wrap(
            alignment: WrapAlignment.end,
            spacing: 4,
            children: [
              TextButton(
                onPressed: _clearBirthDate,
                child: Text(ar ? 'رجوع إلى الحمل' : 'Back to pregnancy'),
              ),
              TextButton(
                onPressed: _pickBirthDate,
                child: Text(ar ? 'تغيير تاريخ الولادة' : 'Change the birth date'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
