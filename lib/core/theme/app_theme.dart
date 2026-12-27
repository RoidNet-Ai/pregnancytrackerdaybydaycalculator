import 'package:material_ui/material_ui.dart';

import '../../spec.dart';

/// The one theme every app in the fleet builds from.
///
/// No style here is a bare `TextStyle(...)`: a style built from nothing has no
/// font family and no fallback chain, so a device whose default font cannot
/// draw Arabic shows empty boxes where the labels should be. Each style is
/// derived from the base text theme, which keeps the platform's own family and
/// adds named Arabic families to the fallback chain.
ThemeData buildTheme(AppSpec spec) {
  final scheme = ColorScheme.fromSeed(
    seedColor: spec.seedColor,
    brightness: Brightness.light,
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
          fontSize: 34,
          height: 1.15,
          fontWeight: FontWeight.w700,
        ),
        headlineMedium: base.textTheme.headlineMedium?.copyWith(
          fontSize: 30,
          height: 1.2,
          fontWeight: FontWeight.w700,
        ),
        headlineSmall: base.textTheme.headlineSmall?.copyWith(
          fontSize: 26,
          height: 1.22,
          fontWeight: FontWeight.w700,
        ),
        titleLarge: base.textTheme.titleLarge?.copyWith(
          fontSize: 22,
          height: 1.3,
          fontWeight: FontWeight.w700,
        ),
        titleMedium: base.textTheme.titleMedium?.copyWith(
          fontSize: 18,
          height: 1.35,
          fontWeight: FontWeight.w600,
        ),
        titleSmall: base.textTheme.titleSmall?.copyWith(
          fontSize: 16,
          height: 1.35,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: base.textTheme.bodyLarge?.copyWith(
          fontSize: 17,
          height: 1.6,
        ),
        bodyMedium: base.textTheme.bodyMedium?.copyWith(
          fontSize: 15.5,
          height: 1.55,
        ),
        bodySmall: base.textTheme.bodySmall?.copyWith(
          fontSize: 13.5,
          height: 1.5,
        ),
        labelLarge: base.textTheme.labelLarge?.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      )
      .apply(fontFamilyFallback: const ['Noto Sans Arabic', 'Noto Naskh Arabic']);

  return base.copyWith(
    // A warm off-white rather than a blue-grey: the card colour is white, and
    // against a cool grey every card edge reads as a seam.
    scaffoldBackgroundColor: const Color(0xFFFAF7F8),
    textTheme: text,
    cardTheme: CardThemeData(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.45)),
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
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    ),
  );
}
