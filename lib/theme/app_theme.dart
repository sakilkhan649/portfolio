// =============================================================================
// File: lib/theme/app_theme.dart
// Purpose: Define the app's visual identity, color scheme, typography, and
//          responsive spacing helpers for a proportional, modern minimalist UI.
// =============================================================================

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/portfolio_controller.dart';

class AppTheme {
  // ===========================================================================
  // 1. COLOR PALETTE (Dynamic Dark/Light Mode Theme Tokens)
  // ===========================================================================
  static const Color darkBackground = Color(0xFF0B0F19);
  static const Color darkCardColor = Color(0xFF141B2D);
  static const Color darkBorderColor = Color(0xFF1E293B);
  static const Color darkTextPrimary = Color(0xFFF8FAFC);
  static const Color darkTextSecondary = Color(0xFF94A3B8);

  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightCardColor = Color(0xFFFFFFFF);
  static const Color lightBorderColor = Color(0xFFE2E8F0);
  static const Color lightTextPrimary = Color(0xFF0F172A);
  static const Color lightTextSecondary = Color(0xFF475569);

  static bool get _isDark {
    try {
      if (Get.isRegistered<PortfolioController>()) {
        return Get.find<PortfolioController>().isDarkMode.value;
      }
    } catch (_) {}
    return Get.isDarkMode;
  }

  static Color get background =>
      _isDark ? darkBackground : lightBackground;
  static Color get cardColor =>
      _isDark ? darkCardColor : lightCardColor;
  static Color get cardHoverColor =>
      _isDark ? const Color(0xFF1A233A) : const Color(0xFFF1F5F9);
  static Color get borderColor =>
      _isDark ? darkBorderColor : lightBorderColor;

  static const Color primaryAccent = Color(0xFFFFB800);
  static const Color secondaryAccent = Color(0xFFFF8A00);
  static const Color gradientStart = Color(0xFFFFC107);
  static const Color gradientEnd = Color(0xFFFF8A00);

  static Color get textPrimary =>
      _isDark ? darkTextPrimary : lightTextPrimary;
  static Color get textSecondary =>
      _isDark ? darkTextSecondary : lightTextSecondary;
  static const Color textMuted = Color(0xFF64748B);

  // ===========================================================================
  // 2. THEME DATA CONFIGURATION
  // ===========================================================================
  static ThemeData get darkTheme {
    final baseTheme = ThemeData.dark(useMaterial3: true);
    final outfitFont = GoogleFonts.outfitTextTheme(baseTheme.textTheme);

    return baseTheme.copyWith(
      scaffoldBackgroundColor: background,
      primaryColor: primaryAccent,
      colorScheme: ColorScheme.dark(
        primary: primaryAccent,
        secondary: secondaryAccent,
        surface: cardColor,
      ),
      textTheme: outfitFont.copyWith(
        displayLarge: outfitFont.displayLarge?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w800,
          letterSpacing: -1.0,
        ),
        displayMedium: outfitFont.displayMedium?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
        headlineLarge: outfitFont.headlineLarge?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w700,
        ),
        headlineMedium: outfitFont.headlineMedium?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: outfitFont.titleLarge?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: outfitFont.bodyLarge?.copyWith(
          color: textSecondary,
          height: 1.6,
        ),
        bodyMedium: outfitFont.bodyMedium?.copyWith(
          color: textSecondary,
          height: 1.5,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: borderColor, width: 1),
        ),
      ),
    );
  }

  static ThemeData get lightTheme {
    final baseTheme = ThemeData.light(useMaterial3: true);
    final outfitFont = GoogleFonts.outfitTextTheme(baseTheme.textTheme);

    const Color lightBg = Color(0xFFF8FAFC);
    const Color lightCard = Color(0xFFFFFFFF);
    const Color lightBorder = Color(0xFFE2E8F0);
    const Color lightTextPrimary = Color(0xFF0F172A);
    const Color lightTextSecondary = Color(0xFF475569);

    return baseTheme.copyWith(
      scaffoldBackgroundColor: lightBg,
      primaryColor: primaryAccent,
      colorScheme: const ColorScheme.light(
        primary: primaryAccent,
        secondary: secondaryAccent,
        surface: lightCard,
      ),
      textTheme: outfitFont.copyWith(
        displayLarge: outfitFont.displayLarge?.copyWith(
          color: lightTextPrimary,
          fontWeight: FontWeight.w800,
          letterSpacing: -1.0,
        ),
        displayMedium: outfitFont.displayMedium?.copyWith(
          color: lightTextPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
        headlineLarge: outfitFont.headlineLarge?.copyWith(
          color: lightTextPrimary,
          fontWeight: FontWeight.w700,
        ),
        headlineMedium: outfitFont.headlineMedium?.copyWith(
          color: lightTextPrimary,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: outfitFont.titleLarge?.copyWith(
          color: lightTextPrimary,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: outfitFont.bodyLarge?.copyWith(
          color: lightTextSecondary,
          height: 1.6,
        ),
        bodyMedium: outfitFont.bodyMedium?.copyWith(
          color: lightTextSecondary,
          height: 1.5,
        ),
      ),
      cardTheme: CardThemeData(
        color: lightCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: lightBorder, width: 1),
        ),
      ),
    );
  }

  static bool isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static Color getBg(BuildContext context) =>
      isDark(context) ? background : const Color(0xFFF8FAFC);

  static Color getCard(BuildContext context) =>
      isDark(context) ? cardColor : const Color(0xFFFFFFFF);

  static Color getBorder(BuildContext context) =>
      isDark(context) ? borderColor : const Color(0xFFE2E8F0);

  static Color getTextPrimary(BuildContext context) =>
      isDark(context) ? textPrimary : const Color(0xFF0F172A);

  static Color getTextSecondary(BuildContext context) =>
      isDark(context) ? textSecondary : const Color(0xFF475569);

  // ===========================================================================
  // 3. RESPONSIVE BREAKPOINTS & LAYOUT HELPERS
  // ===========================================================================
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 768;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 768 &&
      MediaQuery.of(context).size.width < 1024;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1024;

  static double getHorizontalPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= 1400) return (width - 1200) / 2;
    if (width >= 1200) return 60.0;
    if (width >= 1024) return 32.0;
    if (width >= 768) return 24.0;
    return 16.0;
  }
}
