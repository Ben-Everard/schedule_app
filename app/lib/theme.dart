import 'package:flutter/material.dart';

/// The one place colors, spacing, and type live. Every screen pulls from here
/// so the app feels like one calm, warm thing instead of stock Material.
///
/// The palette started on Mom's Today screen (warm cream, a quiet garden
/// green); this lifts those into shared tokens so Dad's screens match.
class AppColors {
  AppColors._();

  /// Warm paper background. The whole app sits on this, never stark white.
  static const background = Color(0xFFFAF7F2);

  /// Slightly raised surface (cards) — a touch lighter than the background.
  static const surface = Color(0xFFFFFDFA);

  /// Garden green — the single accent. Used sparingly, never shouty.
  static const primary = Color(0xFF3B6B3B);
  static const primaryDark = Color(0xFF2F5530);

  /// Soft green wash behind the "right now" card.
  static const nowWash = Color(0xFFEAF2EA);
  static const onNowWash = Color(0xFF3B6B3B);

  /// Text, darkest to faintest.
  static const ink = Color(0xFF2B2B2B);
  static const inkSoft = Color(0xFF4A4A4A);
  static const inkMuted = Color(0xFF8A8A8A);
  static const inkFaint = Color(0xFFA0A0A0);

  /// A warm hairline for dividers and card edges.
  static const line = Color(0xFFEDE7DD);

  /// Status accents (used for Dad's chips). Muted, never alarming.
  static const pending = Color(0xFFB07A2E);
  static const confirmed = Color(0xFF3B6B3B);
  static const cancelled = Color(0xFF9A9A9A);
  static const moved = Color(0xFF5B6B7A);

  /// A soft clay for the rare error/attention line — warm, not red-alert.
  static const attention = Color(0xFFB04A4A);
}

/// Consistent spacing scale — reach for these instead of magic numbers.
class AppSpace {
  AppSpace._();
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const xl = 32.0;
  static const radius = 16.0;
}

ThemeData buildAppTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    brightness: Brightness.light,
  ).copyWith(
    surface: AppColors.background,
    primary: AppColors.primary,
    onSurface: AppColors.ink,
  );

  const base = TextStyle(color: AppColors.ink, height: 1.25);

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.background,
    // One warm type family feel: sizes/weights do the work, color stays calm.
    textTheme: const TextTheme(
      displaySmall: TextStyle(
        fontSize: 52,
        fontWeight: FontWeight.w700,
        height: 1.05,
        color: AppColors.ink,
      ),
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: AppColors.ink,
      ),
      titleLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: AppColors.ink,
      ),
      titleMedium: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.ink,
      ),
      bodyLarge: TextStyle(fontSize: 18, color: AppColors.ink, height: 1.3),
      bodyMedium: TextStyle(fontSize: 16, color: AppColors.inkSoft, height: 1.3),
      labelLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ).apply(bodyColor: base.color, displayColor: AppColors.ink),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.ink,
      elevation: 0,
      scrolledUnderElevation: 0.5,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: AppColors.ink,
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpace.radius),
        side: const BorderSide(color: AppColors.line),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primaryDark,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.line,
      thickness: 1,
      space: 1,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.line),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.line),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primary, width: 2),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.ink,
      contentTextStyle: TextStyle(color: Colors.white, fontSize: 15),
    ),
  );
}
