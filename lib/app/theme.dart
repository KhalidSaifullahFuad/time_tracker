import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppColors {
  static const background = Color(0xFFFFFFFF);
  static const surface = Color(0xFFE3D9FF);
  static const surfaceVariant = Color(0xFFDCCFFF);
  static const dark = Color(0xFF202020);
  static const white = Color(0xFFFFFFFF);
  static const text = Color(0xFF1A1A1A);
  static const textMuted = Color(0xFFAAAAAA);
  static const chartAccent = Color(0xFFFF8A7A);
  static const inputFill = Color(0xFFF5F2FF);
  static const cardShadow = Color(0x0F000000);
}

abstract final class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
}

abstract final class AppRadius {
  static const double card = 16.0;
  static const double input = 10.0;
  static const double pill = 100.0;
  static const double button = 12.0;
}

TextStyle _p({
  double size = 14,
  FontWeight weight = FontWeight.w500,
  Color color = AppColors.text,
}) =>
    GoogleFonts.poppins(fontSize: size, fontWeight: weight, color: color);

abstract final class AppTheme {
  static ThemeData get light => _build(
        background: AppColors.background,
        baseText: AppColors.text,
        brightness: Brightness.light,
      );

  static ThemeData get timerDark => _build(
        background: AppColors.dark,
        baseText: AppColors.white,
        brightness: Brightness.dark,
      );

  static ThemeData _build({
    required Color background,
    required Color baseText,
    required Brightness brightness,
  }) =>
      ThemeData(
        useMaterial3: true,
        brightness: brightness,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme(
          brightness: brightness,
          primary: AppColors.dark,
          onPrimary: AppColors.white,
          secondary: AppColors.surface,
          onSecondary: AppColors.text,
          surface: background,
          onSurface: baseText,
          error: Colors.red,
          onError: AppColors.white,
        ),
        textTheme: TextTheme(
          displayLarge:
              _p(size: 28, weight: FontWeight.w700, color: baseText),
          headlineMedium:
              _p(size: 20, weight: FontWeight.w700, color: baseText),
          titleLarge: _p(size: 16, weight: FontWeight.w700, color: baseText),
          titleMedium: _p(size: 15, weight: FontWeight.w600, color: baseText),
          bodyLarge: _p(size: 14, weight: FontWeight.w500, color: baseText),
          bodyMedium: _p(size: 14, weight: FontWeight.w400, color: baseText),
          bodySmall:
              _p(size: 12, weight: FontWeight.w400, color: AppColors.textMuted),
          labelSmall:
              _p(size: 11, weight: FontWeight.w500, color: baseText),
          labelMedium:
              _p(size: 13, weight: FontWeight.w500, color: baseText),
        ),
        cardTheme: CardTheme(
          color: AppColors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.card),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.inputFill,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.input),
            borderSide: const BorderSide(color: AppColors.surfaceVariant),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.input),
            borderSide: const BorderSide(color: AppColors.surfaceVariant),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.input),
            borderSide: const BorderSide(color: AppColors.dark, width: 1.5),
          ),
          hintStyle: _p(size: 14, color: AppColors.textMuted),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.dark,
            foregroundColor: AppColors.white,
            minimumSize: const Size(double.infinity, 50),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.button),
            ),
            textStyle: _p(size: 15, weight: FontWeight.w700),
          ),
        ),
        bottomAppBarTheme: const BottomAppBarTheme(
          color: AppColors.white,
          elevation: 8,
          shadowColor: Color(0x18000000),
        ),
      );
}
