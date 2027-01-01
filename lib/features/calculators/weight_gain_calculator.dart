import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../signature/gestation.dart';
import 'calc_common.dart';
import 'gestation_math.dart';
import '../../core/art/figures.dart';
import '../../core/art/motion.dart';
import '../../core/clock.dart';

/// The route constant the landing screen wires.
const String weightGainCalculatorRoute = '/calculators/weight-gain';

/// The BMI groups the IOM 2009 guidelines are written in, with the edges the
/// guidelines use: 18.5, 25 and 30.
enum BmiCategory { underweight, normal, overweight, obese }

/// The group a BMI falls in. The edges are the guideline's own cut-offs, and
/// each edge belongs to the group above it: 18.5 is normal weight, 25 is
/// overweight, 30 is obesity.
BmiCategory bmiCategoryFor(double bmi) {
  if (bmi < 18.5) return BmiCategory.underweight;
  if (bmi < 25) return BmiCategory.normal;
  if (bmi < 30) return BmiCategory.overweight;
  return BmiCategory.obese;
}

/// A range of kilograms, low end and high end.
class GainRange {
  const GainRange(this.low, this.high);

  final double low;
  final double high;

  bool contains(double value) => value >= low && value <= high;

  /// "12.5 to 18 kg", with the unit once.
  String label(String lang) {
    final lowText = numLabel(low);
    final highText = numLabel(high);
    final kg = ct('calc_kg', lang);
    return lang == 'ar'
        ? 'من $lowText إلى $highText $kg'
        : '$lowText to $highText $kg';
  }
}

/// The gain the IOM allows in the first trimester, for every BMI group: 0.5 to
/// 2 kg, which is the figure the guidelines' own table carries.
const GainRange firstTrimesterGain = GainRange(0.5, 2.0);

/// What the guidelines say for one BMI group.
class GainPlan {
  const GainPlan({
    required this.bmi,
    required this.category,
    required this.total,
    required this.weekly,
  });

  final double bmi;
  final BmiCategory category;

  /// The recommended gain for the whole pregnancy.
  final GainRange total;

  /// The recommended gain per week in the second and third trimesters.
  final GainRange weekly;

  /// The recommended gain by [weeks] of pregnancy.
  ///
  /// The guidelines' own method, not an average of the total: 0.5 to 2 kg by
  /// the end of the first trimester, then the weekly rate for the group for
  /// every week after 13. Interpolating the total instead would tell a person at
  /// week 20 a number the guideline does not say.
  GainRange rangeAt(double weeks) {
    if (weeks <= 13) return firstTrimesterGain;
    final extra = weeks - 13;
    return GainRange(
      firstTrimesterGain.low + weekly.low * extra,
      firstTrimesterGain.high + weekly.high * extra,
    );
  }
}

/// The plan for a person of [weightKg] and [heightCm] before the pregnancy.
///
/// The numbers are the Institute of Medicine's 2009 guidelines, read on
/// 27 December 2026 from the report's own summary table.
GainPlan gainPlanFor({required double weightKg, required double heightCm}) {
  final metres = heightCm / 100;
  final bmi = weightKg / (metres * metres);
  final category = bmiCategoryFor(bmi);
  switch (category) {
    case BmiCategory.underweight:
      return GainPlan(
        bmi: bmi,
        category: category,
        total: const GainRange(12.5, 18),
        weekly: const GainRange(0.44, 0.58),
      );
    case BmiCategory.normal:
      return GainPlan(
        bmi: bmi,
        category: category,
        total: const GainRange(11.5, 16),
        weekly: const GainRange(0.35, 0.50),
      );
    case BmiCategory.overweight:
      return GainPlan(
        bmi: bmi,
        category: category,
        total: const GainRange(7, 11.5),
        weekly: const GainRange(0.23, 0.33),
      );
    case BmiCategory.obese:
      return GainPlan(
        bmi: bmi,
        category: category,
        total: const GainRange(5, 9),
        weekly: const GainRange(0.17, 0.27),
      );
  }
}

/// Where a person's gain sits against the range for her week.
enum GainVerdict { below, within, above }

GainVerdict verdictFor({required double gainKg, required GainRange range}) {
  if (gainKg < range.low) return GainVerdict.below;
  if (gainKg > range.high) return GainVerdict.above;
  return GainVerdict.within;
}

/// The BMI, the recommended gain, and where she is against it.
class WeightGainCalculatorPage extends StatefulWidget {
  const WeightGainCalculatorPage({super.key, required this.state});

  final AppState state;

  static const String preKey = 'calc_weight_pre';
  static const String heightKey = 'calc_weight_height';
  static const String nowKey = 'calc_weight_now';

  @override
  State<WeightGainCalculatorPage> createState() =>
      _WeightGainCalculatorPageState();
}

class _WeightGainCalculatorPageState extends State<WeightGainCalculatorPage> {
  final _pre = TextEditingController();
  final _height = TextEditingController();
  final _now = TextEditingController();

  @override
  void initState() {
    super.initState();
    _pre.text = widget.state.flag(WeightGainCalculatorPage.preKey) ?? '';
    _height.text = widget.state.flag(WeightGainCalculatorPage.heightKey) ?? '';
    _now.text = widget.state.flag(WeightGainCalculatorPage.nowKey) ?? '';
  }

  @override
  void dispose() {
    _pre.dispose();
    _height.dispose();
    _now.dispose();
    super.dispose();
  }

  static double? _parse(String raw) {
    final text = raw.trim().replaceAll(',', '.');
    if (text.isEmpty) return null;
    final value = double.tryParse(text);
    if (value == null || value <= 0) return null;
    return value;
  }

  void _save(String key, String value) {
    widget.state.setFlag(key, value.trim());
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final theme = Theme.of(context);
    final pre = _parse(_pre.text);
    final height = _parse(_height.text);
    final current = _parse(_now.text);

    final plan = pre != null && height != null
        ? gainPlanFor(weightKg: pre, heightCm: height)
        : null;

    final due = widget.state.dateFlag(kDueDateKey);
    final gestation =
        due == null ? null : gestationAt(dueDate: due, now: appNow());
    final weeks = gestation == null ? null : gestation.weeks + gestation.days / 7;
    final rangeNow =
        plan == null || weeks == null ? null : plan.rangeAt(weeks);
    final gain = pre != null && current != null ? current - pre : null;

    return CalcScaffold(
      title: ct('calc_weight_title', lang),
      children: [
        // Drawn, and it moves: the thing this screen is about.
        SizedBox(
          height: 120,
          child: DrawnArt(
            period: const Duration(seconds: 10),
            build: (t) => WeightFigure(
              t: t,
              primary: theme.colorScheme.primary,
              feel: theme.colorScheme.secondary,
              surface: theme.colorScheme.surface,
            ),
          ),
        ),
        const SizedBox(height: gapM),

        CalcCard(
          children: [
            _field(
              label: ct('wg_pre', lang),
              unit: ct('calc_kg', lang),
              controller: _pre,
              onChanged: (value) {
                _save(WeightGainCalculatorPage.preKey, value);
                setState(() {});
              },
            ),
            _field(
              label: ct('wg_height', lang),
              unit: ct('calc_cm', lang),
              controller: _height,
              onChanged: (value) {
                _save(WeightGainCalculatorPage.heightKey, value);
                setState(() {});
              },
            ),
            _field(
              label: ct('wg_now', lang),
              unit: ct('calc_kg', lang),
              controller: _now,
              onChanged: (value) {
                _save(WeightGainCalculatorPage.nowKey, value);
                setState(() {});
              },
            ),
            Text(
              ct('wg_units_note', lang),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: gapM),
        if (plan == null)
          CalcCard(
            children: [
              Text(ct('wg_missing', lang), style: theme.textTheme.bodyMedium),
            ],
          )
        else ...[
          CalcCard(
            children: [
              CalcFact(
                label: ct('wg_bmi_title', lang),
                value: lat(plan.bmi.toStringAsFixed(1)),
                tone: theme.colorScheme.primary,
              ),
              CalcFact(
                label: ct('wg_cat_label', lang),
                value: _categoryName(plan.category, lang),
                note: ct('wg_edges', lang),
              ),
            ],
          ),
          const SizedBox(height: gapM),
          CalcCard(
            title: ct('wg_total_title', lang),
            children: [
              CalcFact(
                label: ct('wg_total_fact', lang),
                value: plan.total.label(lang),
                tone: theme.colorScheme.primary,
              ),
              CalcFact(
                label: ct('wg_first_trim', lang),
                value: firstTrimesterGain.label(lang),
              ),
              CalcSourceLine(source: weightGainSource, lang: lang),
            ],
          ),
          const SizedBox(height: gapM),
          CalcCard(
            title: ct('wg_week_title', lang),
            children: [
              if (rangeNow == null)
                Text(ct('wg_missing_week', lang),
                    style: theme.textTheme.bodyMedium)
              else ...[
                CalcFact(
                  label: gestation!.label(lang),
                  value: rangeNow.label(lang),
                  tone: theme.colorScheme.primary,
                ),
                Text(
                  ct('wg_method', lang),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                if (gain != null)
                  CalcFact(
                    label: ct('wg_gain_title', lang),
                    value: kgLabel(gain, lang),
                    note: _verdictText(
                      verdictFor(gainKg: gain, range: rangeNow),
                      lang,
                    ),
                  )
                else
                  Text(ct('wg_missing', lang),
                      style: theme.textTheme.bodyMedium),
              ],
            ],
          ),
        ],
        const SizedBox(height: gapM),
        CalcCard(
          title: ct('wg_sources_title', lang),
          children: [
            CalcFact(
              label: ct('wg_nhs_fact', lang),
              value: ct('wg_nhs_value', lang),
              note: ct('wg_nhs_note', lang),
            ),
            CalcFact(
              label: ct('wg_iom_fact', lang),
              value: ct('wg_iom_value', lang),
              note: ct('wg_iom_note', lang),
            ),
            CalcSourceLine(source: weightGainNhsSource, lang: lang),
          ],
        ),
      ],
    );
  }

  Widget _field({
    required String label,
    required String unit,
    required TextEditingController controller,
    required ValueChanged<String> onChanged,
  }) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.bodyMedium),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.done,
          onChanged: onChanged,
          decoration: InputDecoration(suffixText: unit),
        ),
      ],
    );
  }

  String _categoryName(BmiCategory category, String lang) {
    switch (category) {
      case BmiCategory.underweight:
        return ct('wg_cat_under', lang);
      case BmiCategory.normal:
        return ct('wg_cat_normal', lang);
      case BmiCategory.overweight:
        return ct('wg_cat_over', lang);
      case BmiCategory.obese:
        return ct('wg_cat_obese', lang);
    }
  }

  String _verdictText(GainVerdict verdict, String lang) {
    switch (verdict) {
      case GainVerdict.below:
        return ct('wg_below', lang);
      case GainVerdict.within:
        return ct('wg_within', lang);
      case GainVerdict.above:
        return ct('wg_above', lang);
    }
  }
}
