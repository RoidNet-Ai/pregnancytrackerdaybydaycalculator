import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/monetize/ad_banner.dart';
import '../../core/monetize/billing.dart';
import '../../core/monetize/fullscreen_ads.dart';
import '../../core/monetize/native_ad_card.dart';
import '../../core/monetize/paywall.dart';
import '../../core/monetize/rewarded_ad.dart';
import '../../core/state/app_state.dart';
import '../../data/app_spec.dart';
import '../../spec.dart';
import '../ai/ai_page.dart';
import '../calculators/appointment_dates.dart';
import '../calculators/contraction_timer.dart';
import '../checklist/checklist_page.dart';
import '../foods/foods_page.dart';
import '../guide/guide_page.dart';
import '../kicks/kicks_page.dart';
import '../log/log_page.dart';
import '../names/names_page.dart';
import '../program/program_page.dart';
import '../settings/settings_page.dart';
import '../signature/gestation.dart';
import '../week/all_weeks_page.dart';
import 'all_tools_page.dart';

/// Home shell: Today / Weeks / Tools / My log, slim bottom bar with
/// the banner above it. Today is the rich day-by-day page: gradient
/// week hero, countdown, progress, baby size, colored tip block,
/// quick actions, AI door, rewarded entry, native ad, safety door.
class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.state});
  final AppState state;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with WidgetsBindingObserver {
  int _tab = 0;
  DateTime? _backgroundAt;

  AppState get state => widget.state;
  String get lang => state.lang;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    FullscreenAds.preload();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState lifecycle) {
    if (lifecycle == AppLifecycleState.paused) {
      _backgroundAt = DateTime.now();
    } else if (lifecycle == AppLifecycleState.resumed) {
      final since = _backgroundAt;
      _backgroundAt = null;
      if (since != null) {
        FullscreenAds.maybeShowAppOpen(DateTime.now().difference(since));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      _TodayPage(state: state, onWeeks: () => setState(() => _tab = 1)),
      AllWeeksPage(state: state),
      AllToolsPage(state: state),
      LogPage(state: state),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(shortName(lang),
            maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          ValueListenableBuilder<bool>(
            valueListenable: Billing.isPro,
            builder: (context, pro, _) => pro
                ? const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(Icons.workspace_premium,
                        color: Color(0xFFCE4A66)),
                  )
                : IconButton(
                    icon: const Icon(Icons.workspace_premium_outlined),
                    tooltip: t('pro_title', lang),
                    onPressed: () => showPaywall(context, lang: lang),
                  ),
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: t('settings', lang),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => SettingsPage(state: state)),
            ),
          ),
        ],
      ),
      body: IndexedStack(index: _tab, children: pages),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AdBanner(),
          NavigationBar(
            height: 62,
            selectedIndex: _tab,
            onDestinationSelected: (i) => setState(() => _tab = i),
            destinations: [
              NavigationDestination(
                  icon: const Icon(Icons.today_outlined),
                  selectedIcon: const Icon(Icons.today),
                  label: t('tab_today', lang)),
              NavigationDestination(
                  icon: const Icon(Icons.calendar_view_week_outlined),
                  selectedIcon: const Icon(Icons.calendar_view_week),
                  label: t('tab_weeks', lang)),
              NavigationDestination(
                  icon: const Icon(Icons.grid_view_outlined),
                  selectedIcon: const Icon(Icons.grid_view),
                  label: t('tab_tools', lang)),
              NavigationDestination(
                  icon: const Icon(Icons.edit_note_outlined),
                  selectedIcon: const Icon(Icons.edit_note),
                  label: t('tab_log', lang)),
            ],
          ),
        ],
      ),
    );
  }
}

const _fruits = <(String, String)>[
  ('بذرة صغيرة', 'a tiny seed'),
  ('حبة سمسم', 'a sesame seed'),
  ('حبة عدس', 'a lentil'),
  ('حبة توت', 'a blueberry'),
  ('حبة فاصوليا', 'a kidney bean'),
  ('حبة عنب', 'a grape'),
  ('حبة زيتون', 'an olive'),
  ('حبة تين', 'a fig'),
  ('ليمونة صغيرة', 'a lime'),
  ('خوخة', 'a plum'),
  ('ليمونة', 'a lemon'),
  ('تفاحة', 'an apple'),
  ('أفوكادو', 'an avocado'),
  ('بصلة', 'an onion'),
  ('بطاطا حلوة', 'a sweet potato'),
  ('مانجو', 'a mango'),
  ('موزة', 'a banana'),
  ('جزرة', 'a carrot'),
  ('بابايا', 'a papaya'),
  ('فلفل حلو', 'a bell pepper'),
  ('موزة كبيرة', 'a large banana'),
  ('قرنبيط', 'a cauliflower'),
  ('خس', 'a lettuce head'),
  ('ذرة', 'an ear of corn'),
  ('باذنجان', 'an eggplant'),
  ('قرع صغير', 'a small squash'),
  ('أناناس', 'a pineapple'),
  ('شمام', 'a cantaloupe'),
  ('جوز الهند', 'a coconut'),
  ('بطيخة صغيرة', 'a small watermelon'),
  ('بطيخة', 'a watermelon'),
  ('يقطينة', 'a pumpkin'),
];

(String, String) _fruitForWeek(int week) {
  final index = ((week - 4) * _fruits.length ~/ 38).clamp(0, _fruits.length - 1);
  return _fruits[index];
}

class _TodayPage extends StatelessWidget {
  const _TodayPage({required this.state, required this.onWeeks});
  final AppState state;
  final VoidCallback onWeeks;

  String get lang => state.lang;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final due = state.dateFlag(kDueDateKey);
    final now = DateTime.now();
    final week = due == null
        ? null
        : (weeksPregnant(dueDate: due, now: now) + 1).clamp(1, 42);
    final dayInWeek = due == null
        ? null
        : (280 - due.difference(DateTime(now.year, now.month, now.day)).inDays) %
            7;
    final daysLeft =
        due?.difference(DateTime(now.year, now.month, now.day)).inDays;
    final weekData = week == null
        ? null
        : spec.weeks.firstWhere(
            (w) => w.phase == WeekPhase.pregnancy && w.weekNumber == week,
            orElse: () => spec.weeks.first,
          );
    final babyName = state.flag('baby_name');

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 32),
      children: [
        // Gradient hero: week, day, countdown, progress.
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: const LinearGradient(
              colors: [Color(0xFFCE4A66), Color(0xFF9A5A85), Color(0xFF3B6499)],
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.favorite, color: Colors.white, size: 30),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      babyName == null || babyName.isEmpty
                          ? t('onb_welcome_title', lang)
                          : babyName,
                      style: theme.textTheme.titleLarge
                          ?.copyWith(color: Colors.white),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              if (week != null) ...[
                Text(
                  '${t('week_word', lang)} ${lat(week)} · ${t('day_word', lang)} ${lat((dayInWeek ?? 0) + 1)}',
                  style: theme.textTheme.displaySmall
                      ?.copyWith(color: Colors.white, fontWeight: FontWeight.w900),
                ),
                if (weekData != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _cleanTitle(weekData.title(lang)),
                    style: theme.textTheme.titleLarge
                        ?.copyWith(color: Colors.white),
                  ),
                ],
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: (week / 40).clamp(0, 1),
                    minHeight: 12,
                    backgroundColor: Colors.white.withValues(alpha: 0.3),
                    valueColor: const AlwaysStoppedAnimation(Colors.white),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    _chip(
                      Icons.event,
                      '${t('due_date_word', lang)}: ${readableDate(due!, lang)}',
                    ),
                    if (daysLeft != null && daysLeft >= 0)
                      _chip(Icons.hourglass_bottom,
                          '${lat(daysLeft)} ${t('days_left', lang)}'),
                    _chip(
                      Icons.child_care,
                      '${t('baby_size', lang)}: ${lang == 'ar' ? _fruitForWeek(week).$1 : _fruitForWeek(week).$2}',
                    ),
                  ],
                ),
              ] else
                Text(
                  t('onb_date_body', lang),
                  style: theme.textTheme.titleLarge
                      ?.copyWith(color: Colors.white),
                ),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (_) => ProgramPage(state: state)),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFFCE4A66),
                  minimumSize: const Size.fromHeight(56),
                  textStyle: const TextStyle(
                      fontSize: 19, fontWeight: FontWeight.w900),
                ),
                child: Text(t('open_week', lang)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // AI door.
        InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => AiPage(state: state)),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: const Color(0xFF0F9C8E).withValues(alpha: 0.12),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundColor: Color(0xFF0F9C8E),
                  child: Icon(Icons.auto_awesome, color: Colors.white, size: 30),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t('ai_title', lang),
                          style: theme.textTheme.titleLarge),
                      Text(t('ai_body', lang),
                          style: theme.textTheme.bodyLarge),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, size: 30),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Quick actions grid.
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          // Taller tiles when the system text is larger, so the label
          // never overflows its tile at 130% or 200% text.
          childAspectRatio: MediaQuery.textScalerOf(context).scale(1) <= 1.05
              ? 0.84
              : MediaQuery.textScalerOf(context).scale(1) <= 1.45
                  ? 0.62
                  : 0.50,
          children: [
            _action(context, Icons.favorite_outline, const Color(0xFFCE4A66),
                t('kick_title', lang), KicksPage(state: state)),
            _action(context, Icons.timer_outlined, const Color(0xFF3B6499),
                t('contraction_title', lang),
                ContractionTimerPage(state: state)),
            _action(context, Icons.event_available, const Color(0xFF0F9C8E),
                t('home_appointments', lang),
                AppointmentDatesPage(state: state)),
            _action(context, Icons.fact_check_outlined,
                const Color(0xFFB5762E), t('checklist_title', lang),
                ChecklistPage(state: state)),
            _action(context, Icons.restaurant_outlined,
                const Color(0xFF4C7A6B), t('foods_title', lang),
                FoodsPage(state: state)),
            _action(context, Icons.child_care, const Color(0xFF9A5A85),
                t('names_title', lang), NamesPage(state: state)),
          ],
        ),
        const SizedBox(height: 16),
        // Daily tip colored block from this week's cards.
        if (weekData != null && weekData.cards.isNotEmpty)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: const Color(0xFFB5762E).withValues(alpha: 0.12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.lightbulb_outline,
                        color: Color(0xFFB5762E), size: 28),
                    const SizedBox(width: 10),
                    Text(t('today_tip', lang),
                        style: theme.textTheme.titleLarge),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  weekData.cards[now.day % weekData.cards.length].title(lang),
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  weekData.cards[now.day % weekData.cards.length].body(lang),
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
                ),
              ],
            ),
          ),
        const SizedBox(height: 16),
        NativeAdCard(lang: lang),
        // Rewarded entry, visible before free exhaustion.
        ValueListenableBuilder<bool>(
          valueListenable: Billing.isPro,
          builder: (context, pro, _) => pro
              ? const SizedBox.shrink()
              : Card(
                  color: const Color(0xFF3B6499).withValues(alpha: 0.09),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(t('rewarded_title', lang),
                            style: theme.textTheme.titleLarge),
                        const SizedBox(height: 6),
                        Text(t('rewarded_body', lang),
                            style: theme.textTheme.bodyLarge),
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          onPressed: () async {
                            final earned = await RewardedAds.show();
                            if (earned && context.mounted) {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                    builder: (_) => AiPage(state: state)),
                              );
                            }
                          },
                          icon: const Icon(Icons.play_circle_outline),
                          label: Text(t('rewarded_watch', lang)),
                          style: FilledButton.styleFrom(
                              minimumSize: const Size.fromHeight(52)),
                        ),
                      ],
                    ),
                  ),
                ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onWeeks,
                icon: const Icon(Icons.calendar_view_week),
                label: Text(t('weeks_title', lang)),
                style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(54)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => GuidePage(state: state)),
                ),
                icon: const Icon(Icons.menu_book_outlined),
                label: Text(t('guide', lang)),
                style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(54)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Safety door.
        InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => RedFlagPage(lang: lang)),
          ),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: theme.colorScheme.error.withValues(alpha: 0.08),
            ),
            child: Row(
              children: [
                Icon(Icons.health_and_safety_outlined,
                    color: theme.colorScheme.error, size: 30),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    t('red_flags', lang),
                    style: theme.textTheme.titleLarge
                        ?.copyWith(color: theme.colorScheme.error),
                  ),
                ),
                const Icon(Icons.chevron_right, size: 30),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _cleanTitle(String title) {
    final i = title.indexOf(':');
    if (i < 0 || i > 24) return title;
    return title.substring(i + 1).trim();
  }

  Widget _chip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(20),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(width: 6),
            Text(text,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }

  Widget _action(BuildContext context, IconData icon, Color color,
      String label, Widget page) {
    final theme = Theme.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: () => Navigator.of(context)
          .push(MaterialPageRoute(builder: (_) => page))
          .then((_) => FullscreenAds.maybeShowInterstitial()),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          color: color.withValues(alpha: 0.11),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 23,
              backgroundColor: color,
              child: Icon(icon, color: Colors.white, size: 25),
            ),
            const SizedBox(height: 8),
            Flexible(
              child: Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// When to get help now. The one page allowed to shout.
class RedFlagPage extends StatelessWidget {
  const RedFlagPage({super.key, required this.lang});
  final String lang;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final alert = theme.colorScheme.error;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text(t('red_flags', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
        children: [
          for (final item in spec.redFlags)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: alert.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (item.now)
                        Icon(Icons.warning_amber, color: alert, size: 26),
                      if (item.now) const SizedBox(width: 8),
                      Expanded(
                        child: Text(item.title(lang),
                            style: theme.textTheme.titleLarge
                                ?.copyWith(color: alert)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(item.body(lang),
                      style: theme.textTheme.bodyLarge?.copyWith(height: 1.5)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
