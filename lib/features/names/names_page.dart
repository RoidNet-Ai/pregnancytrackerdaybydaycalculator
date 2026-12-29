import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/monetize/billing.dart';
import '../../core/monetize/native_ad_card.dart';
import '../../core/monetize/paywall.dart';
import '../../core/monetize/rewarded_ad.dart';
import '../../core/state/app_state.dart';

class _Name {
  const _Name(this.ar, this.en, this.meaningAr, this.meaningEn);
  final String ar;
  final String en;
  final String meaningAr;
  final String meaningEn;
  String name(String lang) => lang == 'ar' ? ar : en;
  String meaning(String lang) => lang == 'ar' ? meaningAr : meaningEn;
}

const _girls = <_Name>[
  _Name('ليان', 'Layan', 'اللين والنعومة', 'Softness and ease'),
  _Name('نور', 'Noor', 'الضوء', 'Light'),
  _Name('مريم', 'Maryam', 'اسم عريق محبوب', 'A beloved classic name'),
  _Name('فاطمة', 'Fatima', 'اسم عريق محبوب', 'A beloved classic name'),
  _Name('سارة', 'Sara', 'الفرح والسرور', 'Joy and happiness'),
  _Name('هنا', 'Hana', 'السعادة', 'Happiness'),
  _Name('ريم', 'Reem', 'الغزال الأبيض', 'White gazelle'),
  _Name('لينا', 'Lina', 'النخلة الصغيرة', 'Young palm tree'),
  _Name('آية', 'Aya', 'علامة ومعجزة', 'A sign, a wonder'),
  _Name('دانا', 'Dana', 'اللؤلؤة الكبيرة', 'Large pearl'),
  _Name('جنى', 'Jana', 'ثمار الجنة', 'Fruits of paradise'),
  _Name('تالا', 'Tala', 'النخلة الصغيرة', 'Young palm tree'),
  _Name('رنا', 'Rana', 'النظر بإعجاب', 'A loving gaze'),
  _Name('سلمى', 'Salma', 'السليمة الآمنة', 'Safe and sound'),
  _Name('ياسمين', 'Yasmin', 'زهرة عطرة', 'Fragrant flower'),
  _Name('حلا', 'Hala', 'الحلاوة', 'Sweetness'),
  _Name('ميرا', 'Mira', 'الرائعة', 'Wonderful'),
  _Name('لارا', 'Lara', 'النجمة المضيئة', 'Bright star'),
  _Name('نايا', 'Naya', 'الغزال الصغير', 'Young gazelle'),
  _Name('إيمان', 'Iman', 'الإيمان والثقة', 'Faith and trust'),
  _Name('أمل', 'Amal', 'الأمل والرجاء', 'Hope'),
  _Name('دينا', 'Dina', 'المدينة المضيئة', 'City of light'),
  _Name('رزان', 'Razan', 'الوقار والهدوء', 'Calm dignity'),
  _Name('شام', 'Sham', 'بلاد الشام', 'The Levant'),
  _Name('فرح', 'Farah', 'الفرح', 'Joy'),
  _Name('ليلى', 'Layla', 'الليل الجميل', 'Beautiful night'),
  _Name('لجين', 'Lujain', 'الفضة', 'Silver'),
  _Name('مسك', 'Misk', 'عطر المسك', 'Musk perfume'),
  _Name('نغم', 'Nagham', 'اللحن الجميل', 'Beautiful melody'),
  _Name('وتين', 'Wateen', 'شريان القلب', 'Artery of the heart'),
  _Name('أليس', 'Alice', 'النبيلة', 'Noble'),
  _Name('صوفيا', 'Sofia', 'الحكمة', 'Wisdom'),
  _Name('إيما', 'Emma', 'الكاملة', 'Whole and complete'),
  _Name('أوليفيا', 'Olivia', 'شجرة الزيتون', 'Olive tree'),
  _Name('آفا', 'Ava', 'الحياة', 'Life'),
  _Name('ميلا', 'Mila', 'العزيزة', 'Dear one'),
  _Name('إيلا', 'Ella', 'النور', 'Light'),
  _Name('ليلي', 'Lily', 'زهرة الزنبق', 'Lily flower'),
  _Name('روز', 'Rose', 'الوردة', 'Rose'),
  _Name('كلارا', 'Clara', 'المضيئة', 'Bright and clear'),
];

const _boys = <_Name>[
  _Name('محمد', 'Mohammad', 'المحمود', 'The praised one'),
  _Name('أحمد', 'Ahmad', 'الأكثر حمدًا', 'Most praised'),
  _Name('يوسف', 'Youssef', 'اسم عريق محبوب', 'A beloved classic name'),
  _Name('عمر', 'Omar', 'العامر بالحياة', 'Full of life'),
  _Name('علي', 'Ali', 'العالي الرفيع', 'High and noble'),
  _Name('كريم', 'Karim', 'الكريم المعطاء', 'Generous'),
  _Name('سامي', 'Sami', 'الرفيع المقام', 'High in rank'),
  _Name('طارق', 'Tarek', 'النجم الطارق', 'Morning star'),
  _Name('زيد', 'Zaid', 'الزيادة والنماء', 'Growth and increase'),
  _Name('آدم', 'Adam', 'أول البشر', 'First human'),
  _Name('ليث', 'Laith', 'الأسد', 'Lion'),
  _Name('فارس', 'Fares', 'الفارس الشجاع', 'Brave knight'),
  _Name('رامي', 'Rami', 'الرامي الماهر', 'Skilled archer'),
  _Name('نبيل', 'Nabil', 'النبيل الشريف', 'Noble'),
  _Name('وسيم', 'Wassim', 'الحسن الجميل', 'Handsome'),
  _Name('جمال', 'Jamal', 'الجمال', 'Beauty'),
  _Name('حسن', 'Hassan', 'الحسن الطيب', 'Good and kind'),
  _Name('خالد', 'Khaled', 'الخالد الباقي', 'Eternal'),
  _Name('سليم', 'Salim', 'السليم الآمن', 'Safe and sound'),
  _Name('نور', 'Noor', 'الضوء', 'Light'),
  _Name('إلياس', 'Elias', 'اسم عريق محبوب', 'A beloved classic name'),
  _Name('جاد', 'Jad', 'الكرم والعطاء', 'Generosity'),
  _Name('راكان', 'Rakan', 'الثبات والوقار', 'Steady dignity'),
  _Name('سيف', 'Saif', 'السيف', 'Sword'),
  _Name('تيم', 'Taim', 'العاشق', 'Devoted'),
  _Name('كنان', 'Kinan', 'الستر والوقاية', 'Protection'),
  _Name('ليام', 'Liam', 'الحامي القوي', 'Strong protector'),
  _Name('نوح', 'Noah', 'الراحة والطمأنينة', 'Rest and comfort'),
  _Name('أوليفر', 'Oliver', 'شجرة الزيتون', 'Olive tree'),
  _Name('إيليا', 'Elijah', 'اسم عريق', 'A classic name'),
  _Name('ماتيو', 'Mateo', 'هدية الله', 'Gift of God'),
  _Name('لوكاس', 'Lucas', 'المضيء', 'Bright'),
  _Name('ليفي', 'Levi', 'المرتبط', 'Joined'),
  _Name('إيثان', 'Ethan', 'القوي الثابت', 'Strong and firm'),
  _Name('جيمس', 'James', 'اسم عريق', 'A classic name'),
  _Name('بن', 'Ben', 'الابن', 'Son'),
  _Name('هنري', 'Henry', 'حاكم البيت', 'Ruler of the home'),
  _Name('ألكس', 'Alex', 'المدافع', 'Defender'),
  _Name('ثيو', 'Theo', 'هدية', 'Gift'),
  _Name('أوسكار', 'Oscar', 'صديق الغزلان', 'Friend of deer'),
];

/// Baby names with meanings. First 35% of each list is free (count
/// shown), a rewarded video opens 10 more, Pro opens all. Hearts are
/// saved on the phone and can be removed with a tap.
class NamesPage extends StatefulWidget {
  const NamesPage({super.key, required this.state});
  final AppState state;

  @override
  State<NamesPage> createState() => _NamesPageState();
}

class _NamesPageState extends State<NamesPage> {
  static const _favKey = 'name_favorites';
  static const _unlockKey = 'names_unlocked_extra';
  Set<String> _favorites = {};
  int _extra = 0;
  bool _girlsTab = true;

  String get lang => widget.state.lang;
  List<_Name> get _list => _girlsTab ? _girls : _boys;
  int get _freeCount => (_list.length * 0.35).ceil();
  int get _openCount => Billing.isPro.value
      ? _list.length
      : (_freeCount + _extra).clamp(0, _list.length);

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((prefs) {
      if (!mounted) return;
      setState(() {
        _favorites = (prefs.getStringList(_favKey) ?? []).toSet();
        _extra = prefs.getInt(_unlockKey) ?? 0;
      });
    });
  }

  Future<void> _toggle(_Name name) async {
    final key = name.en;
    setState(() {
      if (_favorites.contains(key)) {
        _favorites.remove(key);
      } else {
        _favorites.add(key);
      }
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_favKey, _favorites.toList());
  }

  Future<void> _watchMore() async {
    final earned = await RewardedAds.show();
    if (!earned || !mounted) return;
    setState(() => _extra += 10);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_unlockKey, _extra);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final saved = [..._girls, ..._boys]
        .where((n) => _favorites.contains(n.en))
        .toList();
    return Scaffold(
      appBar: AppBar(title: Text(t('names_title', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          Text(t('names_body', lang), style: theme.textTheme.bodyLarge),
          const SizedBox(height: 6),
          Text(t('names_free_note', lang),
              style: theme.textTheme.bodyLarge
                  ?.copyWith(color: theme.colorScheme.primary)),
          const SizedBox(height: 14),
          SegmentedButton<bool>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(value: true, label: Text(t('names_girls', lang))),
              ButtonSegment(value: false, label: Text(t('names_boys', lang))),
            ],
            selected: {_girlsTab},
            onSelectionChanged: (v) => setState(() => _girlsTab = v.first),
          ),
          const SizedBox(height: 10),
          Text(
            t('free_count', lang)
                .replaceAll('{free}', lat(_openCount))
                .replaceAll('{total}', lat(_list.length)),
            style: theme.textTheme.titleMedium
                ?.copyWith(color: theme.colorScheme.primary),
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < _list.length; i++) ...[
            if (i == 6) NativeAdCard(lang: lang),
            if (i < _openCount)
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
                  title: Text(_list[i].name(lang),
                      style: theme.textTheme.titleLarge),
                  subtitle: Text(_list[i].meaning(lang),
                      style: theme.textTheme.bodyLarge),
                  trailing: IconButton(
                    icon: Icon(
                      _favorites.contains(_list[i].en)
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: theme.colorScheme.primary,
                      size: 30,
                    ),
                    onPressed: () => _toggle(_list[i]),
                  ),
                ),
              )
            else if (i == _openCount)
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                color: theme.colorScheme.primary.withValues(alpha: 0.08),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.lock_outline,
                              color: theme.colorScheme.primary, size: 28),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              '${lat(_list.length - _openCount)} ${t('names_title', lang)}',
                              style: theme.textTheme.titleLarge,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: _watchMore,
                        icon: const Icon(Icons.play_circle_outline),
                        label: Text(t('rewarded_watch', lang)),
                        style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(52)),
                      ),
                      TextButton(
                        onPressed: () => showPaywall(context, lang: lang),
                        child: Text(t('pro_names', lang)),
                      ),
                    ],
                  ),
                ),
              ),
          ],
          const SizedBox(height: 16),
          Text(t('names_saved', lang), style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          if (saved.isEmpty)
            Text(t('names_none', lang), style: theme.textTheme.bodyLarge)
          else
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final name in saved)
                  Chip(
                    label: Text(name.name(lang),
                        style: theme.textTheme.titleMedium),
                    deleteIcon: const Icon(Icons.close, size: 18),
                    onDeleted: () => _toggle(name),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
