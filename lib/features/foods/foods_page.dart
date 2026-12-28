import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/arabic.dart';
import '../../core/widgets/widgets.dart';
import '../../core/state/app_state.dart';
import '../../data/app_spec.dart';
import '../../spec.dart';

/// "9 of 36 foods" / "9 من 36 طعاماً". The noun follows the total, not the
/// number shown: 3 to 10 take the plural أطعمة, 11 and up the singular
/// accusative طعاماً, and the dual after من is genitive طعامين. A literal
/// طعاماً for every total is wrong the day the list holds three items.
String foodsCount(int shown, int total, String lang) {
  if (lang != 'ar') return '${lat(shown)} of ${lat(total)} foods';
  final unit = arUnit(total,
      one: 'طعام', two: 'طعامين', few: 'أطعمة', many: 'طعاماً');
  return '${lat(shown)} من ${lat(total)} $unit';
}

/// The food list: what the health authorities say to avoid, cook, limit or
/// check in pregnancy, with the body each rule comes from under it.
///
/// The date at the top is the point of the page as much as the rows are.
/// Pregnancy food guidance changes, and a safety list with no date on it looks
/// current forever.
class FoodsPage extends StatefulWidget {
  const FoodsPage({super.key, required this.state});

  final AppState state;

  @override
  State<FoodsPage> createState() => _FoodsPageState();
}

class _FoodsPageState extends State<FoodsPage> {
  String _query = '';
  FoodStatus? _status;

  static const _statusOrder = <FoodStatus>[
    FoodStatus.avoid,
    FoodStatus.cook,
    FoodStatus.limit,
    FoodStatus.check,
    FoodStatus.fine,
  ];

  String _statusLabel(FoodStatus status, String lang) {
    switch (status) {
      case FoodStatus.avoid:
        return lang == 'ar' ? 'تجنبي' : 'Avoid';
      case FoodStatus.cook:
        return lang == 'ar' ? 'فقط إذا طُهي جيداً' : 'Only if cooked through';
      case FoodStatus.limit:
        return lang == 'ar' ? 'بحد أقصى' : 'Limit';
      case FoodStatus.check:
        return lang == 'ar' ? 'تحققي من الملصق' : 'Check the label';
      case FoodStatus.fine:
        return lang == 'ar' ? 'ليس في القائمة' : 'Not on the list';
    }
  }

  /// The body's short name. The full citation is a tap away on the row; a
  /// citation taller than the claim makes the list hard to read.
  String _shortBody(Source source, String lang) {
    final host = (Uri.tryParse(source.url)?.host ?? '').toLowerCase();
    if (host.endsWith('nhs.uk')) {
      return lang == 'ar' ? 'الصحة البريطانية' : 'NHS';
    }
    if (host.endsWith('tommys.org')) {
      return lang == 'ar' ? 'توميز' : "Tommy's";
    }
    return sourceLabel(source, lang);
  }

  Color _tone(FoodStatus status, ColorScheme scheme) {
    switch (status) {
      case FoodStatus.avoid:
        return scheme.error;
      case FoodStatus.cook:
        return const Color(0xFF9A6B12);
      case FoodStatus.limit:
        return const Color(0xFF2C6E9B);
      case FoodStatus.check:
        return const Color(0xFF6B4E9B);
      case FoodStatus.fine:
        return const Color(0xFF1B7F5A);
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final query = _query.trim().toLowerCase();
    final foods = spec.foods.where((food) {
      final matchesStatus = _status == null || food.status == _status;
      final matchesQuery = query.isEmpty ||
          food.nameEn.toLowerCase().contains(query) ||
          food.nameAr.contains(query) ||
          food.noteEn.toLowerCase().contains(query) ||
          food.noteAr.contains(query);
      return matchesStatus && matchesQuery;
    }).toList();
    final reviewed = spec.foodsReviewedOn;

    return Scaffold(
      appBar: AppBar(title: Text(spec.foodTitle(lang))),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Icon(Icons.verified_outlined, color: scheme.primary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        reviewed == null
                            ? (lang == 'ar'
                                ? 'القائمة مأخوذة من الصحة البريطانية وتوميز.'
                                : 'This list comes from the NHS and Tommy\'s.')
                            : (lang == 'ar'
                                ? 'رُوجعت في ${readableDate(reviewed, lang)} مقابل الصحة البريطانية وتوميز'
                                : 'Reviewed ${readableDate(reviewed, lang)} against the NHS and Tommy\'s'),
                        style: const TextStyle(height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
            child: TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: lang == 'ar' ? 'ابحثي عن طعام' : 'Search a food',
                border: const OutlineInputBorder(),
                isDense: true,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 2, 12, 0),
            // Wrapped, not scrolled: a horizontal scroller hides filters, and a
            // reader who cannot see the fifth status does not know it exists.
            child: Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                FilterChip(
                  label: Text(lang == 'ar' ? 'الكل' : 'All'),
                  selected: _status == null,
                  onSelected: (_) => setState(() => _status = null),
                ),
                for (final status in _statusOrder)
                  FilterChip(
                    label: Text(_statusLabel(status, lang)),
                    selected: _status == status,
                    onSelected: (_) => setState(() => _status = status),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 2, 16, 6),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                foodsCount(foods.length, spec.foods.length, lang),
                style: theme.textTheme.bodySmall,
              ),
            ),
          ),
          Expanded(
            child: foods.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(28),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircleAvatar(
                            radius: 36,
                            backgroundColor:
                                scheme.primary.withValues(alpha: 0.12),
                            child: Icon(Icons.search_off,
                                size: 38, color: scheme.primary),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            lang == 'ar'
                                ? 'لا نتيجة. جرّبي كلمة أخرى.'
                                : 'Nothing found. Try another word.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleLarge,
                          ),
                          const SizedBox(height: 16),
                          FilledButton(
                            onPressed: () => setState(() => _query = ''),
                            style: FilledButton.styleFrom(
                                minimumSize: const Size(180, 54)),
                            child: Text(lang == 'ar'
                                ? 'عرض كل الأطعمة'
                                : 'Show all foods'),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    itemCount: foods.length,
                    separatorBuilder: (context, index) =>
                        const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final food = foods[index];
                      final tone = _tone(food.status, scheme);
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    food.name(lang),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      height: 1.3,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: tone.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    _statusLabel(food.status, lang),
                                    style: TextStyle(
                                      color: tone,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(food.note(lang),
                                style: const TextStyle(height: 1.45)),
                            const SizedBox(height: 6),
                            for (final source in food.sources)
                              InkWell(
                                onTap: () async {
                                  final uri = Uri.tryParse(source.url);
                                  if (uri == null) return;
                                  await launchUrl(uri,
                                      mode: LaunchMode.externalApplication);
                                },
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 2),
                                  child: Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          reviewed == null
                                              ? _shortBody(source, lang)
                                              : lang == 'ar'
                                                  ? '${_shortBody(source, lang)} · قرئ في ${readableDate(reviewed, lang)}'
                                                  : '${_shortBody(source, lang)} · read ${readableDate(reviewed, lang)}',
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(
                                            color: scheme.onSurfaceVariant,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      Icon(Icons.open_in_new,
                                          size: 12,
                                          color: scheme.onSurfaceVariant),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
