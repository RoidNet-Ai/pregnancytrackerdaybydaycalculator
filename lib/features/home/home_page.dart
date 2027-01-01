import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/monetize/ad_banner.dart';
import '../../core/monetize/billing.dart';
import '../../core/monetize/fullscreen_ads.dart';
import '../../core/monetize/native_ad_card.dart';
import '../../core/monetize/paywall.dart';
import '../../core/monetize/rewarded_ad.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import '../../spec.dart';
import '../ai/ai_page.dart';
import '../calculators/contraction_timer.dart';
import '../checklist/checklist_page.dart';
import '../kicks/kicks_page.dart';
import '../log/log_page.dart';
import '../settings/settings_page.dart';
import '../signature/gestation.dart';
import '../week/all_weeks_page.dart';
import '../week/week_page.dart';
import 'all_tools_page.dart';
import '../../core/clock.dart';

/// Home shell: Today / Weeks / Tools / My log, slim bottom bar with
/// the banner above it.
///
/// Today is now-first (owner rules 2026-12-29): organized hero for
/// the current week, then only what she needs now - baby, body, one
/// thing to do, the tool for this stage, assistant, safety. Future
/// weeks, names, guides and postpartum live behind their own doors
/// (Weeks / Tools), not scattered here.
///
/// Android back on home is double-press to exit: first press shows
/// a clear notice and stays, second within 2 seconds exits. Back
/// from another tab returns to Today first. Subpages are pushed
/// routes, so their back steps back normally and never exits.
class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.state});
  final AppState state;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with WidgetsBindingObserver {
  int _tab = 0;
  DateTime? _backgroundAt;
  DateTime? _lastBackAt;

  AppState get state => widget.state;
  String get lang => state.lang;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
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
      // Prime app-open now: the next warm resume is its show.
      FullscreenAds.primeAppOpen();
    } else if (lifecycle == AppLifecycleState.resumed) {
      final since = _backgroundAt;
      _backgroundAt = null;
      if (since != null) {
        FullscreenAds.maybeShowAppOpen(DateTime.now().difference(since));
      }
    }
  }

  void _onBack() {
    if (_tab != 0) {
      setState(() => _tab = 0);
      _lastBackAt = null;
      return;
    }
    final now = appNow();
    final last = _lastBackAt;
    if (last != null && now.difference(last) <= const Duration(seconds: 2)) {
      SystemNavigator.pop();
      return;
    }
    _lastBackAt = now;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            t('exit_notice', lang),
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      _TodayPage(state: state, onWeeks: () => setState(() => _tab = 1)),
      AllWeeksPage(state: state),
      AllToolsPage(state: state),
      LogPage(state: state),
    ];
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _onBack();
      },
      child: Scaffold(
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
    final now = appNow();
    final today = DateTime(now.year, now.month, now.day);
    final week = due == null
        ? null
        : (weeksPregnant(dueDate: due, now: now) + 1).clamp(1, 42);
    final dayInWeek =
        due == null ? null : (280 - due.difference(today).inDays) % 7;
    final daysLeft = due?.difference(today).inDays;
    final weekIndex = week == null
        ? -1
        : spec.weeks.indexWhere(
            (w) => w.phase == WeekPhase.pregnancy && w.weekNumber == week);
    final weekData = weekIndex < 0 ? null : spec.weeks[weekIndex];

    void openCurrentWeek() {
      if (weekIndex < 0) {
        onWeeks();
        return;
      }
      Navigator.of(context).push(
        MaterialPageRoute(
            builder: (_) => WeekPage(state: state, index: weekIndex)),
      );
    }

    // One next step: first unticked step of this week, else the tip.
    String? nextStep;
    if (weekData != null) {
      for (var s = 0; s < weekData.steps.length; s++) {
        if (!state.isStepDone('w${weekIndex}s$s')) {
          nextStep = weekData.steps[s].title(lang);
          break;
        }
      }
      nextStep ??= weekData.tip(lang).isEmpty ? null : weekData.tip(lang);
    }

    // The tool for this stage, promoted contextually.
    final (stageIcon, stageLabel, stagePage) = switch (week ?? 0) {
      >= 36 => (
          Icons.timer_outlined,
          t('stage_contractions', lang),
          ContractionTimerPage(state: state) as Widget
        ),
      >= 20 => (
          Icons.favorite_outline,
          t('stage_kicks', lang),
          KicksPage(state: state) as Widget
        ),
      _ => (
          Icons.fact_check_outlined,
          t('stage_checklist', lang),
          ChecklistPage(state: state) as Widget
        ),
    };

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 32),
      children: [
        // Organized hero: one headline, short subtitle, progress with
        // percent, tidy info grid, one primary button.
        Container(
          padding: const EdgeInsets.fromLTRB(22, 20, 22, 20),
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
              if (week != null) ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        '${t('week_word', lang)} ${lat(week)} · ${t('day_word', lang)} ${lat((dayInWeek ?? 0) + 1)}',
                        style: theme.textTheme.headlineMedium?.copyWith(
                            color: Colors.white, fontWeight: FontWeight.w900),
                      ),
                    ),
                    const Icon(Icons.favorite, color: Colors.white, size: 30),
                  ],
                ),
                if (weekData != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    _cleanTitle(weekData.title(lang)),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium
                        ?.copyWith(color: Colors.white, height: 1.35),
                  ),
                ],
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: (week / 40).clamp(0, 1),
                          minHeight: 10,
                          backgroundColor: Colors.white.withValues(alpha: 0.3),
                          valueColor:
                              const AlwaysStoppedAnimation(Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${lat(((week / 40).clamp(0, 1) * 100).round())}%',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w900),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _infoCell(Icons.event, t('due_date_word', lang),
                        readableDate(due!, lang)),
                    if (daysLeft != null && daysLeft >= 0)
                      _infoCell(Icons.hourglass_bottom, t('days_left', lang),
                          lat(daysLeft)),
                    _infoCell(
                        Icons.child_care,
                        t('baby_size', lang),
                        lang == 'ar'
                            ? _fruitForWeek(week).$1
                            : _fruitForWeek(week).$2),
                  ],
                ),
              ] else
                Text(
                  t('onb_date_body', lang),
                  style: theme.textTheme.titleLarge
                      ?.copyWith(color: Colors.white),
                ),
              const SizedBox(height: 18),
              Semantics(
                container: true,
                button: true,
                label: t('open_week', lang),
                child: Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  onTap: openCurrentWeek,
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    height: 56,
                    alignment: Alignment.center,
                    child: Text(
                      t('open_week', lang),
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFFCE4A66),
                      ),
                    ),
                  ),
                ),
                ),
              ),
            ],
          ),
        ),
        if (weekData != null) ...[
          const SizedBox(height: 22),
          Text(t('for_you_now', lang),
              style: theme.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 12),
          _nowCard(
            context,
            icon: Icons.child_care,
            color: const Color(0xFFCE4A66),
            title: t('baby_now', lang),
            body: weekData.development(lang),
            onTap: openCurrentWeek,
          ),
          _nowCard(
            context,
            icon: Icons.self_improvement,
            color: const Color(0xFF3B6499),
            title: t('body_now', lang),
            body: weekData.symptoms(lang).isNotEmpty
                ? weekData.symptoms(lang)
                : weekData.body(lang),
            onTap: openCurrentWeek,
          ),
          if (nextStep != null && nextStep.isNotEmpty)
            _nowCard(
              context,
              icon: Icons.check_circle_outline,
              color: const Color(0xFF0F9C8E),
              title: t('do_now', lang),
              body: nextStep,
              onTap: openCurrentWeek,
            ),
        ],
        const SizedBox(height: 6),
        // Stage tool: one clear door for this stage.
        _door(
          context,
          icon: stageIcon,
          color: const Color(0xFF9A5A85),
          title: stageLabel,
          page: stagePage,
        ),
        const SizedBox(height: 12),
        // Assistant door, compact.
        _door(
          context,
          icon: Icons.auto_awesome,
          color: const Color(0xFF0F9C8E),
          title: t('ai_title', lang),
          subtitle: t('ai_body', lang),
          page: AiPage(state: state),
        ),
        const SizedBox(height: 16),
        NativeAdCard(lang: lang),
        // Rewarded entry, visible before free exhaustion, one line.
        ValueListenableBuilder<bool>(
          valueListenable: Billing.isPro,
          builder: (context, pro, _) => pro
              ? const SizedBox.shrink()
              : Card(
                  color: const Color(0xFF3B6499).withValues(alpha: 0.09),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.play_circle_outline,
                                color: Color(0xFF3B6499), size: 30),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(t('rewarded_body', lang),
                                  style: theme.textTheme.titleMedium),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: () async {
                            final earned = await RewardedAds.show();
                            if (earned && context.mounted) {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                    builder: (_) => AiPage(state: state)),
                              );
                            }
                          },
                          style: FilledButton.styleFrom(
                              minimumSize: const Size.fromHeight(50)),
                          child: Text(t('rewarded_watch', lang)),
                        ),
                      ],
                    ),
                  ),
                ),
        ),
        const SizedBox(height: 12),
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
                Icon(lang == 'ar' ? Icons.chevron_left : Icons.chevron_right,
                    size: 30),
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

  Widget _infoCell(IconData icon, String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 22),
          const SizedBox(height: 6),
          Text(label,
              maxLines: 2,
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.85),
                  fontSize: 13,
                  fontWeight: FontWeight.w700)),
          const SizedBox(height: 2),
          Text(value,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }

  Widget _nowCard(
    BuildContext context, {
    required IconData icon,
    required Color color,
    required String title,
    required String body,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    if (body.trim().isEmpty) return const SizedBox.shrink();
    final preview = ShortText.previewOf(body, 150).join(' ');
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: color.withValues(alpha: 0.10),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: color,
                child: Icon(icon, color: Colors.white, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: theme.textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.w900)),
                    const SizedBox(height: 4),
                    Text(preview,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyLarge
                            ?.copyWith(height: 1.45)),
                  ],
                ),
              ),
              Icon(lang == 'ar' ? Icons.chevron_left : Icons.chevron_right,
                  size: 28, color: color),
            ],
          ),
        ),
      ),
    );
  }

  Widget _door(
    BuildContext context, {
    required IconData icon,
    required Color color,
    required String title,
    String? subtitle,
    required Widget page,
  }) {
    final theme = Theme.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: () => Navigator.of(context)
          .push(MaterialPageRoute(builder: (_) => page))
          .then((_) => FullscreenAds.maybeShowInterstitial()),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: color.withValues(alpha: 0.11),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: color,
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: theme.textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.w900)),
                  if (subtitle != null)
                    Text(subtitle, style: theme.textTheme.bodyLarge),
                ],
              ),
            ),
            Icon(lang == 'ar' ? Icons.chevron_left : Icons.chevron_right,
                size: 30),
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
                  // Safety text stays fully visible, in short paragraphs.
                  ShortText(text: item.body(lang), lang: lang, previewChars: 100000),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
