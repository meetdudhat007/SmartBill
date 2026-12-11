import 'package:flutter/material.dart';

/// Centralized design tokens for SmartBill across Android and Windows.
/// Visual identity stays identical on both platforms; only layout adapts.
abstract final class AppPalette {
  // Brand colors (provisional professional slate-indigo & emerald accents)
  static const Color primary = Color(0xFF1E3A8A);
  static const Color primaryLight = Color(0xFF3B82F6);
  static const Color primaryDark = Color(0xFF172554);

  static const Color secondary = Color(0xFF0F766E);
  static const Color accent = Color(0xFF2563EB);

  // Light theme neutrals
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightElevatedSurface = Color(0xFFF1F5F9);
  static const Color lightPrimaryText = Color(0xFF0F172A);
  static const Color lightSecondaryText = Color(0xFF475569);
  static const Color lightBorder = Color(0xFFE2E8F0);

  // Dark theme neutrals
  static const Color darkBackground = Color(0xFF0B1120);
  static const Color darkSurface = Color(0xFF111827);
  static const Color darkElevatedSurface = Color(0xFF1E293B);
  static const Color darkPrimaryText = Color(0xFFF8FAFC);
  static const Color darkSecondaryText = Color(0xFF94A3B8);
  static const Color darkBorder = Color(0xFF293548);

  // Semantic colors
  static const Color success = Color(0xFF15803D);
  static const Color successSoftLight = Color(0xFFDCFCE7);
  static const Color successSoftDark = Color(0xFF14532D);

  static const Color warning = Color(0xFFB45309);
  static const Color warningSoftLight = Color(0xFFFEF3C7);
  static const Color warningSoftDark = Color(0xFF78350F);

  static const Color error = Color(0xFFB91C1C);
  static const Color errorSoftLight = Color(0xFFFEE2E2);
  static const Color errorSoftDark = Color(0xFF7F1D1D);

  static const Color info = Color(0xFF1D4ED8);
  static const Color infoSoftLight = Color(0xFFDBEAFE);
  static const Color infoSoftDark = Color(0xFF1E3A8A);
}

abstract final class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}

abstract final class AppRadii {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double pill = 999;
}

abstract final class AppDimensions {
  static const double sidebarWidth = 256;
  static const double inputHeight = 48;
  static const double buttonHeight = 48;
  static const double cardBorderWidth = 1;
  static const double mobileBottomBarHeight = 68;
  static const double topBarHeight = 64;
  static const double authCardMaxWidth = 440;
  static const double formCardMaxWidth = 680;
}

abstract final class AppTypography {
  static const String fontFamily = 'Inter';

  static const double displaySize = 28;
  static const double headlineSize = 22;
  static const double titleSize = 18;
  static const double subtitleSize = 15;
  static const double bodySize = 14;
  static const double captionSize = 12;

  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
}
