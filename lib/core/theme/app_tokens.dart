import 'package:flutter/material.dart';

/// Design tokens for Noor app - Islamic, calm, premium feel
/// Primary: Deep teal/blue-green (Islamic aesthetic)
abstract class AppTokens {
  // Primary palette (teal/emerald - Islamic accent)
  static const Color primaryLight = Color(0xFF0D7377);
  static const Color primaryDark = Color(0xFF14A3A8);
  static const Color primaryVariantLight = Color(0xFF0A5C5F);
  static const Color primaryVariantDark = Color(0xFF1BC4C9);

  // Surface colors
  static const Color surfaceLight = Color(0xFFF8FAF9);
  static const Color surfaceDark = Color(0xFF0F1419);
  static const Color surfaceVariantLight = Color(0xFFE8F4F3);
  static const Color surfaceVariantDark = Color(0xFF1A2332);

  // Background
  static const Color backgroundLight = Color(0xFFF0F5F4);
  static const Color backgroundDark = Color(0xFF0A0F12);

  // Card
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF151E26);

  // Text
  static const Color textPrimaryLight = Color(0xFF1A2E2A);
  static const Color textPrimaryDark = Color(0xFFE8EDEC);
  static const Color textSecondaryLight = Color(0xFF5A6E6A);
  static const Color textSecondaryDark = Color(0xFF9BA8A5);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Error
  static const Color errorLight = Color(0xFFB91C1C);
  static const Color errorDark = Color(0xFFEF4444);

  // Spacing
  static const double spacingXs = 4.0;
  static const double spacingSm = 8.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;
  static const double spacingXxl = 48.0;

  // Radius
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;

  // Typography - Changa for Arabic & English
  static const String fontFamily = 'Changa';
  static const String tafsirFontFamily = 'Changa';
  static const String uiFontFamily = 'Changa';

  // Quran text sizes (for reader - user adjustable)
  static const double quranFontSizeDefault = 24.0;
  static const double quranFontSizeMin = 18.0;
  static const double quranFontSizeMax = 36.0;

  static const double tafsirFontSizeDefault = 16.0;
  static const double translationFontSizeDefault = 18.0;
}
