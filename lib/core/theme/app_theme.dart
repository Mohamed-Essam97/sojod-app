import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_tokens.dart';

class AppTheme {
  static ThemeData light() {
    final base = GoogleFonts.changaTextTheme();
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: AppTokens.primaryLight,
        primaryContainer: AppTokens.primaryVariantLight,
        secondary: AppTokens.primaryLight,
        surface: AppTokens.surfaceLight,
        error: AppTokens.errorLight,
        onPrimary: AppTokens.textOnPrimary,
        onSurface: AppTokens.textPrimaryLight,
        onSurfaceVariant: AppTokens.textSecondaryLight,
        onError: AppTokens.textOnPrimary,
      ),
      scaffoldBackgroundColor: AppTokens.backgroundLight,
      cardTheme: CardThemeData(
        color: AppTokens.cardLight,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        ),
      ),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: AppTokens.surfaceLight,
        foregroundColor: AppTokens.textPrimaryLight,
        titleTextStyle: TextStyle(
          color: AppTokens.textPrimaryLight,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      textTheme: _textTheme(base, AppTokens.textPrimaryLight, AppTokens.textSecondaryLight),
      fontFamily: GoogleFonts.changa().fontFamily,
      dividerTheme: DividerThemeData(
        color: AppTokens.textSecondaryLight.withValues(alpha: 0.2),
        thickness: 1,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppTokens.cardLight,
        selectedItemColor: AppTokens.primaryLight,
        unselectedItemColor: AppTokens.textSecondaryLight,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  static ThemeData dark() {
    final base = GoogleFonts.changaTextTheme();
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: AppTokens.primaryDark,
        primaryContainer: AppTokens.primaryVariantDark,
        secondary: AppTokens.primaryDark,
        surface: AppTokens.surfaceDark,
        error: AppTokens.errorDark,
        onPrimary: AppTokens.textOnPrimary,
        onSurface: AppTokens.textPrimaryDark,
        onSurfaceVariant: AppTokens.textSecondaryDark,
        onError: AppTokens.textOnPrimary,
      ),
      scaffoldBackgroundColor: AppTokens.backgroundDark,
      cardTheme: CardThemeData(
        color: AppTokens.cardDark,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        ),
      ),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: AppTokens.surfaceDark,
        foregroundColor: AppTokens.textPrimaryDark,
        titleTextStyle: TextStyle(
          color: AppTokens.textPrimaryDark,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      textTheme: _textTheme(base, AppTokens.textPrimaryDark, AppTokens.textSecondaryDark),
      fontFamily: GoogleFonts.changa().fontFamily,
      dividerTheme: DividerThemeData(
        color: AppTokens.textSecondaryDark.withValues(alpha: 0.3),
        thickness: 1,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppTokens.cardDark,
        selectedItemColor: AppTokens.primaryDark,
        unselectedItemColor: AppTokens.textSecondaryDark,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  static TextTheme _textTheme(TextTheme base, Color primary, Color secondary) {
    return base.copyWith(
      displayLarge: base.displayLarge?.copyWith(color: primary, fontWeight: FontWeight.bold),
      displayMedium: base.displayMedium?.copyWith(color: primary, fontWeight: FontWeight.bold),
      displaySmall: base.displaySmall?.copyWith(color: primary, fontWeight: FontWeight.w600),
      headlineLarge: base.headlineLarge?.copyWith(color: primary, fontWeight: FontWeight.w600),
      headlineMedium: base.headlineMedium?.copyWith(color: primary, fontWeight: FontWeight.w600),
      headlineSmall: base.headlineSmall?.copyWith(color: primary, fontWeight: FontWeight.w600),
      titleLarge: base.titleLarge?.copyWith(color: primary, fontWeight: FontWeight.w600),
      titleMedium: base.titleMedium?.copyWith(color: primary, fontWeight: FontWeight.w500),
      titleSmall: base.titleSmall?.copyWith(color: primary, fontWeight: FontWeight.w500),
      bodyLarge: base.bodyLarge?.copyWith(color: primary),
      bodyMedium: base.bodyMedium?.copyWith(color: primary),
      bodySmall: base.bodySmall?.copyWith(color: secondary),
      labelLarge: base.labelLarge?.copyWith(color: primary, fontWeight: FontWeight.w500),
      labelMedium: base.labelMedium?.copyWith(color: secondary),
      labelSmall: base.labelSmall?.copyWith(color: secondary),
    );
  }
}
