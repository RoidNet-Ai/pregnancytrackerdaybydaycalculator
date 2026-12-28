import 'package:material_ui/material_ui.dart';

import '../../spec.dart';

/// The colours the app is allowed, and what each one means.
///
/// Four hues at most, and the primary stays dominant. A block of the week page
/// carries a tint of the hue that names its kind - the baby, what she may feel,
/// what her body is doing - so the eye knows what kind of thing it is looking
/// at before it reads a word. A tint is a ground: never a border, never a
/// badge, never an icon, because a block with a tint and a border and an icon
/// is decoration rather than a signal.
///
/// The red is the same in every palette. A warning colour that changes with
/// the theme is not a warning colour.
class AppPalette {
  const AppPalette({
    required this.primary,
    required this.feel,
    required this.body,
  });

  /// The app's own colour: buttons, the week arc, the block about the baby.
  final Color primary;

  /// What she may feel.
  final Color feel;

  /// What her body is doing.
  final Color body;

  /// The only colour allowed to shout, in every palette.
  static const Color alert = Color(0xFFB3261E);

  /// A warm rose, pulled towards coral so it sits with the peach illustrations
  /// rather than fighting them.
  static const AppPalette rose = AppPalette(
    primary: Color(0xFFCE4A66),
    feel: Color(0xFFB5762E),
    body: Color(0xFF4C7A6B),
  );

  /// A clear teal, the complement of a peach ground, pushed bright enough to
  /// read as light rather than as ink. This is the app's colour.
  static const AppPalette aqua = AppPalette(
    primary: Color(0xFF0F9C8E),
    feel: Color(0xFFC96A38),
    body: Color(0xFF3B6499),
  );

  /// The plum the app shipped with, lightened and slightly desaturated.
  static const AppPalette plum = AppPalette(
    primary: Color(0xFF9A5A85),
    feel: Color(0xFFA9762F),
    body: Color(0xFF56796B),
  );
}

/// The one theme every app in the fleet builds from.
///
/// No style here is a bare `TextStyle(...)`: a style built from nothing has no
/// font family and no fallback chain, so a device whose default font cannot
/// draw Arabic shows empty boxes where the labels should be. Each style is
/// derived from the base text theme, which keeps the platform's own family and
/// adds named Arabic families to the fallback chain.
ThemeData buildTheme(AppSpec spec,
    {String lang = 'en', AppPalette palette = AppPalette.aqua}) {
  // Arabic at the same point size reads smaller and tighter than Latin: its
  // letters carry their height in the joins, not in the x-height, and its
  // diacritics need room above the line. So Arabic gets its own size and
  // leading rather than sharing the Latin scale, and the page is not set at
  // one size that is comfortable in English and cramped in Arabic.
  final arabic = lang == 'ar';
  double size(double latin, double arabicSize) =>
      arabic ? arabicSize : latin;
  double lead(double latin, double arabicLead) =>
      arabic ? arabicLead : latin;

  final scheme = ColorScheme.fromSeed(
    seedColor: spec.seedColor,
    brightness: Brightness.light,
  ).copyWith(
    // The palette, not the seed: the seed is what the app was, and a colour
    // that has to be told apart from grey needs to be set, not derived.
    primary: palette.primary,
    onPrimary: Colors.white,
    secondary: palette.feel,
    tertiary: palette.body,
    error: AppPalette.alert,
    // Two inks, and they are far enough apart to see. The generated pair sits
    // close enough that a heading, a subtitle and a paragraph all read at the
    // same weight of grey, which is what makes a page feel flat rather than
    // quiet.
    onSurface: const Color(0xFF171013),
    onSurfaceVariant: const Color(0xFF564A50),
    outlineVariant: const Color(0xFFD6C6CD),
    surface: Colors.white,
  );
  // The family is named and shipped rather than left to the platform: a device
  // whose system font cannot draw Arabic shows empty boxes, and a capture can
  // only load a family the app carries.
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: 'Almarai',
  );
  // Sizes are set here rather than left to the Material defaults, because the
  // defaults are built for a dense settings screen and this app is a page of
  // reading. Every size is one step larger than stock, the line heights are set
  // so a paragraph breathes, and the weights are kept to two: heavy for a
  // heading, normal for everything else. Nothing is smaller than 13.
  final text = base.textTheme
      .copyWith(
        displaySmall: base.textTheme.displaySmall?.copyWith(
          fontSize: size(35, 36),
          height: lead(1.15, 1.25),
          fontWeight: FontWeight.w700,
        ),
        headlineMedium: base.textTheme.headlineMedium?.copyWith(
          fontSize: size(30, 31),
          height: lead(1.2, 1.3),
          fontWeight: FontWeight.w700,
        ),
        headlineSmall: base.textTheme.headlineSmall?.copyWith(
          fontSize: size(26, 27),
          height: lead(1.24, 1.34),
          fontWeight: FontWeight.w700,
        ),
        titleLarge: base.textTheme.titleLarge?.copyWith(
          fontSize: size(22, 23),
          height: lead(1.3, 1.4),
          fontWeight: FontWeight.w700,
        ),
        titleMedium: base.textTheme.titleMedium?.copyWith(
          fontSize: size(18, 19),
          height: lead(1.35, 1.45),
          fontWeight: FontWeight.w600,
        ),
        titleSmall: base.textTheme.titleSmall?.copyWith(
          fontSize: size(16, 17),
          height: lead(1.35, 1.45),
          fontWeight: FontWeight.w600,
        ),
        // The body is the page. It is set for a long read: a generous size, a
        // lead of 1.68 in Latin and 1.8 in Arabic, and no line of it asked to
        // fit where it does not.
        bodyLarge: base.textTheme.bodyLarge?.copyWith(
          fontSize: size(18, 19),
          height: lead(1.7, 1.82),
        ),
        bodyMedium: base.textTheme.bodyMedium?.copyWith(
          fontSize: size(15.5, 16.5),
          height: lead(1.6, 1.72),
        ),
        bodySmall: base.textTheme.bodySmall?.copyWith(
          fontSize: size(13.5, 14.5),
          height: lead(1.55, 1.65),
        ),
        labelLarge: base.textTheme.labelLarge?.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      )
      .apply(fontFamilyFallback: const ['Noto Sans Arabic', 'Noto Naskh Arabic']);

  return base.copyWith(
    // The page is tinted and the cards are white, and the gap between the two
    // is wide enough that a card reads as a sheet on a page rather than a
    // slightly different white. The tint is cool now that the app is teal: a
    // warm page under a cool primary reads as two apps sharing a screen.
    scaffoldBackgroundColor: const Color(0xFFEDF3F2),
    textTheme: text,
    cardTheme: CardThemeData(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.6)),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        // Derived, not built: the button label keeps the same family and the
        // same Arabic fallback as the rest of the screen.
        textStyle: text.labelLarge?.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
        // A filled button's label is white on its fill, and the tonal variant
        // inherits this theme: without an explicit foreground it keeps tonal's
        // default onSecondaryContainer, a dark tone. On the teal fill that reads
        // as a dead control - the first screen's only action, in the owner's own
        // screenshot. Nothing in this app checks a colour pairing, which is why
        // nothing failed when the theme set a background and left the label to a
        // default; this line is that pairing.
        foregroundColor: Colors.white,
      ).copyWith(backgroundBuilder: glossBackground),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    ),
  );
}

/// A soft light from above, on the app's buttons and nothing else.
///
/// A control is a surface you press, so it catches the light: a gradient that
/// is a shade lighter at the top, the colour itself through the middle, and a
/// shade darker at the foot. It is deliberately small - a highlight that reads
/// as a surface, not a shine - and it never touches text, a card ground or a
/// page, because a glossy page is cheap and a glossy button is considered.
Widget glossBackground(
    BuildContext context, Set<WidgetState> states, Widget? child) {
  if (states.contains(WidgetState.disabled)) return const SizedBox.shrink();
  final base = Theme.of(context).colorScheme.primary;
  // Clipped to the button's own shape: an unclipped gradient squares off the
  // rounded corners, which is the tell that a decoration was laid over a
  // control rather than built into it.
  return ClipRRect(
    borderRadius: BorderRadius.circular(16),
    child: DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.alphaBlend(Colors.white.withValues(alpha: 0.24), base),
            base,
            Color.alphaBlend(Colors.black.withValues(alpha: 0.10), base),
          ],
          stops: const [0.0, 0.52, 1.0],
        ),
      ),
      child: child,
    ),
  );
}
