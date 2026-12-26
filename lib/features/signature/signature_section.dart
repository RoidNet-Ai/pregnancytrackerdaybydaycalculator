import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import 'gestation.dart';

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
        Row(
          children: [
            Expanded(
              child: Text(
                overdue
                    ? (ar
                        ? 'تجاوزتِ موعد الولادة بـ ${lat(-days)} يوماً'
                        : 'You are ${lat(-days)} days past your due date')
                    : (ar
                        ? 'أنتِ في الأسبوع ${lat(weeks)}'
                        : 'You are in week ${lat(weeks)}'),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            Flexible(
              child: Pill(
                overdue
                    ? (ar ? 'الموعد فات' : 'past due')
                    : (ar
                        ? '${lat(days)} يوماً متبقياً'
                        : '${lat(days)} days to go'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: (weeks / 40).clamp(0.0, 1.0),
            minHeight: 10,
            backgroundColor: scheme.surfaceContainerHighest,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(ar ? 'البداية' : 'start',
                style: Theme.of(context).textTheme.bodySmall),
            Text(ar ? 'الأسبوع 40' : 'week 40',
                style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
        if (weekEntry != null) ...[
          const SizedBox(height: 12),
          Container(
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
                if (weekEntry.size(lang).isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    ar
                        ? 'بحجم ${weekEntry.size(lang)} تقريباً'
                        : 'About the size of ${weekEntry.size(lang)}',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  Text(
                    t('size_illustration', lang),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
                // The three parts of the week the app that came before this one
                // showed, kept because they are what people open it for: what is
                // developing, what she may feel, and the week's own tip.
                if (weekEntry.development(lang).isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(t('development', lang),
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 2),
                  Text(weekEntry.development(lang),
                      style: Theme.of(context).textTheme.bodySmall),
                ],
                if (weekEntry.symptoms(lang).isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(t('symptoms', lang),
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 2),
                  Text(weekEntry.symptoms(lang),
                      style: Theme.of(context).textTheme.bodySmall),
                ],
                if (weekEntry.tip(lang).isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(t('week_tip', lang),
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 2),
                  Text(weekEntry.tip(lang),
                      style: Theme.of(context).textTheme.bodySmall),
                ],
                // The old app repeated the advice line on the week page, and it
                // was right to: this is the screen that reads most like advice.
                const SizedBox(height: 10),
                Text(
                  spec.disclaimer(lang),
                  style: Theme.of(context).textTheme.bodySmall,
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
        const SizedBox(height: 4),
        // The birth can come before the due date, so the way into the recovery
        // half cannot live inside the "past due" box: it is offered on every
        // pregnancy card.
        Wrap(
          alignment: WrapAlignment.end,
          spacing: 4,
          children: [
            TextButton(
              onPressed: _pickDueDate,
              child: Text(ar ? 'تغيير موعد الولادة' : 'Change the due date'),
            ),
            TextButton(
              onPressed: _pickBirthDate,
              child: Text(ar
                  ? 'إن وصل المولود فأدخلي تاريخ الولادة'
                  : 'If the baby has arrived, set the birth date'),
            ),
          ],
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
          Container(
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
