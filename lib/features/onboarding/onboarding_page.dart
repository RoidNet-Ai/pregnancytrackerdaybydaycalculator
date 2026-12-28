import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/monetize/paywall.dart';
import '../../core/state/app_state.dart';
import '../signature/gestation.dart';

/// Step-by-step first run, one step per page, large bold type:
/// language, welcome, due date (or last period), baby name (optional),
/// safety. Then the paywall once; closing it shows the discount offer;
/// closing that goes home.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key, required this.state});
  final AppState state;

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _controller = PageController();
  final _nameController = TextEditingController();
  int _page = 0;
  DateTime? _dueDate;
  bool _useLmp = false;
  bool _finishing = false;

  static const _pages = 5;

  String get lang => widget.state.lang;

  @override
  void dispose() {
    _controller.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _go(int page) {
    _controller.animateToPage(
      page,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      locale: Locale(lang),
      initialDate: _useLmp
          ? now.subtract(const Duration(days: 60))
          : now.add(const Duration(days: 140)),
      firstDate: _useLmp
          ? now.subtract(const Duration(days: 320))
          : now.subtract(const Duration(days: 30)),
      lastDate: _useLmp ? now : now.add(const Duration(days: 320)),
    );
    if (picked == null) return;
    setState(() {
      _dueDate = _useLmp ? dueDateFromLastPeriod(picked) : picked;
    });
  }

  Future<void> _finish() async {
    if (_finishing) return;
    _finishing = true;
    final state = widget.state;
    if (_dueDate != null) {
      await state.setFlag(kDueDateKey, _dueDate!.toIso8601String());
    }
    final name = _nameController.text.trim();
    if (name.isNotEmpty) await state.setFlag('baby_name', name);
    if (!mounted) return;
    // Paywall once after onboarding. Close -> discount -> home.
    await showPaywall(context, lang: lang);
    await state.completeOnboarding();
  }

  Widget _step({
    required IconData icon,
    required Color color,
    required String title,
    required String body,
    required Widget child,
  }) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 24, 28, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CircleAvatar(
            radius: 44,
            backgroundColor: color.withValues(alpha: 0.14),
            child: Icon(icon, size: 46, color: color),
          ),
          const SizedBox(height: 24),
          Text(title,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineMedium),
          const SizedBox(height: 12),
          Text(body,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.5)),
          const SizedBox(height: 28),
          child,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  for (var i = 0; i < _pages; i++)
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        height: 7,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: i <= _page
                              ? scheme.primary
                              : scheme.primary.withValues(alpha: 0.18),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (p) => setState(() => _page = p),
                children: [
                  _step(
                    icon: Icons.language,
                    color: scheme.primary,
                    title: t('onb_lang_title', lang),
                    body: t('onb_welcome_body', lang),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        FilledButton(
                          onPressed: () => widget.state.setLocale('ar'),
                          style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(62),
                            backgroundColor: lang == 'ar'
                                ? scheme.primary
                                : scheme.surfaceContainerHighest,
                            foregroundColor:
                                lang == 'ar' ? Colors.white : scheme.onSurface,
                            textStyle: const TextStyle(
                                fontSize: 22, fontWeight: FontWeight.w800),
                          ),
                          child: const Text('العربية'),
                        ),
                        const SizedBox(height: 14),
                        FilledButton(
                          onPressed: () => widget.state.setLocale('en'),
                          style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(62),
                            backgroundColor: lang == 'en'
                                ? scheme.primary
                                : scheme.surfaceContainerHighest,
                            foregroundColor:
                                lang == 'en' ? Colors.white : scheme.onSurface,
                            textStyle: const TextStyle(
                                fontSize: 22, fontWeight: FontWeight.w800),
                          ),
                          child: const Text('English'),
                        ),
                      ],
                    ),
                  ),
                  _step(
                    icon: Icons.favorite,
                    color: const Color(0xFFCE4A66),
                    title: t('onb_welcome_title', lang),
                    body: t('onb_welcome_body', lang),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        gradient: const LinearGradient(
                          colors: [Color(0xFFCE4A66), Color(0xFF9A5A85)],
                        ),
                      ),
                      child: Text(
                        lang == 'ar'
                            ? '42 أسبوعًا · أدوات بسيطة · مساعد ذكي'
                            : '42 weeks · Simple tools · Smart assistant',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleLarge
                            ?.copyWith(color: Colors.white),
                      ),
                    ),
                  ),
                  _step(
                    icon: Icons.calendar_month,
                    color: const Color(0xFF0F9C8E),
                    title: t('onb_date_title', lang),
                    body: t('onb_date_body', lang),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SegmentedButton<bool>(
                          showSelectedIcon: false,
                          segments: [
                            ButtonSegment(
                                value: false,
                                label: Text(t('due_date_word', lang))),
                            ButtonSegment(
                                value: true,
                                label: Text(t('onb_lmp_title', lang))),
                          ],
                          selected: {_useLmp},
                          onSelectionChanged: (v) =>
                              setState(() => _useLmp = v.first),
                        ),
                        const SizedBox(height: 18),
                        FilledButton.icon(
                          onPressed: _pickDate,
                          icon: const Icon(Icons.event, size: 26),
                          label: Text(
                            _dueDate == null
                                ? t('onb_pick', lang)
                                : readableDate(_dueDate!, lang),
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w800),
                          ),
                          style: FilledButton.styleFrom(
                              minimumSize: const Size.fromHeight(62)),
                        ),
                      ],
                    ),
                  ),
                  _step(
                    icon: Icons.child_care,
                    color: const Color(0xFFB5762E),
                    title: t('onb_name_title', lang),
                    body: t('onb_name_body', lang),
                    child: TextField(
                      controller: _nameController,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineSmall,
                      decoration: InputDecoration(
                        hintText: lang == 'ar' ? 'اسم طفلك' : 'Baby name',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        contentPadding: const EdgeInsets.all(20),
                      ),
                    ),
                  ),
                  _step(
                    icon: Icons.shield_outlined,
                    color: const Color(0xFF3B6499),
                    title: t('onb_safe_title', lang),
                    body: t('onb_safe_body', lang),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3B6499).withValues(alpha: 0.09),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Text(
                        t('ai_disclaimer', lang),
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 8, 28, 24),
              child: Row(
                children: [
                  if (_page > 0)
                    TextButton(
                      onPressed: () => _go(_page - 1),
                      child: Text(t('back', lang),
                          style: const TextStyle(fontSize: 18)),
                    ),
                  const Spacer(),
                  if (_page == 2 && _dueDate == null)
                    TextButton(
                      onPressed: () => _go(_page + 1),
                      child: Text(t('skip', lang),
                          style: const TextStyle(fontSize: 18)),
                    ),
                  const SizedBox(width: 10),
                  FilledButton(
                    onPressed: _page == _pages - 1
                        ? _finish
                        : () => _go(_page + 1),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(150, 58),
                      textStyle: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.w800),
                    ),
                    child: Text(_page == _pages - 1
                        ? t('start_now', lang)
                        : t('next', lang)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
