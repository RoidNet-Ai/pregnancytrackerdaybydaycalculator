import 'package:material_ui/material_ui.dart';

import 'core/state/app_state.dart';
import 'data/app_spec.dart';
import 'core/theme/app_theme.dart';
import 'features/calculators/appointment_dates.dart';
import 'features/calculators/calculators_index.dart';
import 'features/calculators/contraction_timer.dart';
import 'features/calculators/due_date_calculator.dart';
import 'features/calculators/gestation_reference.dart';
import 'features/calculators/weight_gain_calculator.dart';
import 'features/home/home_page.dart';
import 'features/onboarding/onboarding_page.dart';
import 'features/postpartum/pp_routes.dart';
import 'features/threeam/threeam_widgets.dart';

class AppRoot extends StatelessWidget {
  const AppRoot({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        final locale = state.locale;
        return MaterialApp(
          title: spec.name(locale.languageCode),
          debugShowCheckedModeBanner: false,
          theme: buildTheme(spec, lang: state.lang),
          locale: locale,
          supportedLocales: const [Locale('en'), Locale('ar')],
          // The plural: the list includes the widgets and cupertino delegates
          // as well as the material one. With the material delegate alone plus
          // the English-only DefaultWidgetsLocalizations, the framework throws
          // "locale ar is not supported by all of its localization delegates"
          // on the Arabic boot - the language most of these apps open in.
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          builder: (context, child) {
            return Directionality(
              textDirection:
                  locale.languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr,
              child: child ?? const SizedBox.shrink(),
            );
          },
          // The calculators export their route names rather than registering
          // them, so the one place that knows about every screen is here. An
          // unknown name returns null and the framework falls through to its
          // own handling rather than showing a blank page.
          onGenerateRoute: (settings) {
            // The 3am answer owns a family of routes (/threeam and
            // /threeam/<id>) rather than a fixed list, so it resolves its own
            // and returns null for anything else. Asked first, because its
            // names are a prefix rather than a constant.
            final threeAm = threeAmRouteFor(settings, state);
            if (threeAm != null) return threeAm;
            final WidgetBuilder? builder = switch (settings.name) {
              calculatorsIndexRoute => (_) => CalculatorsIndexPage(state: state),
              dueDateCalculatorRoute => (_) => DueDateCalculatorPage(state: state),
              gestationReferenceRoute => (_) => GestationReferencePage(state: state),
              weightGainCalculatorRoute => (_) => WeightGainCalculatorPage(state: state),
              contractionTimerRoute => (_) => ContractionTimerPage(state: state),
              appointmentDatesRoute => (_) => AppointmentDatesPage(state: state),
              // The postpartum half exports its table rather than nine names
              // to repeat, so the two halves of the app meet here and nowhere
              // else. An unknown name still returns null.
              _ => ppRouteTable(state)[settings.name],
            };
            if (builder == null) return null;
            return MaterialPageRoute<void>(builder: builder, settings: settings);
          },
          home: _FirstRunGate(state: state),
        );
      },
    );
  }
}

class _FirstRunGate extends StatefulWidget {
  const _FirstRunGate({required this.state});
  final AppState state;

  @override
  State<_FirstRunGate> createState() => _FirstRunGateState();
}

class _FirstRunGateState extends State<_FirstRunGate> {
  // The first run used to be the home screen with a disclaimer dialog laid over
  // it: a person was asked to agree to something before being told what the app
  // was, and the first thing she saw was a warning about a screen she could not
  // read yet. It is three panels now, the disclaimer on the last of them, and
  // the home screen appears when she says she is ready.
  @override
  Widget build(BuildContext context) => widget.state.onboarded
      ? HomePage(state: widget.state)
      : OnboardingPage(state: widget.state);
}
