import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/art/onboarding_art.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../data/app_spec.dart';

/// The three panels a person sees before anything else.
///
/// Each panel is one idea, one drawing and two lines, on a page of its own: the
/// swipe is the whole interaction, and nothing on a panel is a question. The
/// disclaimer is the last panel rather than a dialog over the first one, because
/// a dialog asks a person to agree to something before she has been told what
/// the app is, and that is how the old first run opened.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key, required this.state});

  final AppState state;

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // The app root watches the state, so completing the intro is the whole
  // navigation: the root rebuilds and the home screen is what is behind this
  // page. Pushing the home from here as well would stack two of them.
  Future<void> _finish() async {
    await widget.state.completeOnboarding();
  }

  void _next() {
    if (_page == 2) {
      _finish();
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 12, 0),
                child: TextButton(
                  onPressed: _finish,
                  child: Text(t('skip', lang)),
                ),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (page) => setState(() => _page = page),
                children: [
                  _Panel(
                    art: OnboardingArt(
                      panel: OnboardingPanel.week,
                      semanticsLabel: t('onb_week_title', lang),
                    ),
                    title: t('onb_week_title', lang),
                    body: t('onb_week_body', lang),
                  ),
                  _Panel(
                    art: OnboardingArt(
                      panel: OnboardingPanel.schedule,
                      semanticsLabel: t('onb_schedule_title', lang),
                    ),
                    title: t('onb_schedule_title', lang),
                    body: t('onb_schedule_body', lang),
                  ),
                  _Panel(
                    art: OnboardingArt(
                      panel: OnboardingPanel.call,
                      semanticsLabel: t('onb_call_title', lang),
                    ),
                    title: t('onb_call_title', lang),
                    body: t('onb_call_body', lang),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(24, 0, 24, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < 3; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      height: 8,
                      width: i == _page ? 22 : 8,
                      decoration: BoxDecoration(
                        color: i == _page
                            ? scheme.primary
                            : scheme.primary.withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                ],
              ),
            ),
            if (_page == 2)
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(24, 14, 24, 0),
                child: Text(
                  spec.disclaimer(lang),
                  style: theme.textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(24, 12, 24, 24),
              child: FilledButton(
                onPressed: _next,
                child: Text(
                  _page == 2 ? t('start_now', lang) : t('next', lang),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.art, required this.title, required this.body});

  final Widget art;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // The drawing takes a share of the panel rather than a fixed aspect ratio:
    // a fixed one overflows a short screen - a landscape phone, or a small
    // device with a large system font - and the whole panel scrolls instead,
    // which is what this does when the text needs more room than there is.
    return LayoutBuilder(
      builder: (context, constraints) {
        // The picture is square, and square means square: the side is taken
        // from the width the text column actually has, not from the panel's
        // width before its padding. A side larger than that width is silently
        // squeezed by the column, and a box that is narrower than it is tall
        // crops a square image and cuts whatever sits at its edge.
        final inner = constraints.maxWidth - 56;
        final side = math.min(inner, constraints.maxHeight * 0.58);
        return SingleChildScrollView(
          padding: const EdgeInsetsDirectional.fromSTEB(28, 8, 28, 8),
          // The block is centred in the space the panel has, not pinned to the
          // top of it: a panel whose picture and two lines sit in the upper
          // half and leave a hand's width of nothing under them looks like a
          // screen that failed to fill. The minimum height keeps the centring,
          // and a panel that genuinely needs more room still scrolls.
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight - 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // A square drawing area, centred, so the picture keeps its whole
                // composition on a short screen instead of being cropped to a
                // strip: a cover fit in a wide short box cuts the top off.
                Center(
                  child: SizedBox(
                    width: side,
                    height: side,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(28),
                      child: art,
                    ),
                  ),
                ),
                const SizedBox(height: 26),
                Text(
                  title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontSize: 28,
                    height: 1.2,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  body,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontSize: 17,
                    height: 1.55,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
