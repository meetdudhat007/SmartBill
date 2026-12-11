import 'package:flutter/material.dart';
import 'package:smartbill_app/core/theme/app_tokens.dart';

@immutable
class SmartBillThemeColors extends ThemeExtension<SmartBillThemeColors> {
  const SmartBillThemeColors({
    required this.background,
    required this.surface,
    required this.elevatedSurface,
    required this.primaryText,
    required this.secondaryText,
    required this.border,
    required this.success,
    required this.successContainer,
    required this.warning,
    required this.warningContainer,
    required this.error,
    required this.errorContainer,
    required this.info,
    required this.infoContainer,
  });

  final Color background;
  final Color surface;
  final Color elevatedSurface;
  final Color primaryText;
  final Color secondaryText;
  final Color border;
  final Color success;
  final Color successContainer;
  final Color warning;
  final Color warningContainer;
  final Color error;
  final Color errorContainer;
  final Color info;
  final Color infoContainer;

  static const SmartBillThemeColors light = SmartBillThemeColors(
    background: AppPalette.lightBackground,
    surface: AppPalette.lightSurface,
    elevatedSurface: AppPalette.lightElevatedSurface,
    primaryText: AppPalette.lightPrimaryText,
    secondaryText: AppPalette.lightSecondaryText,
    border: AppPalette.lightBorder,
    success: AppPalette.success,
    successContainer: AppPalette.successSoftLight,
    warning: AppPalette.warning,
    warningContainer: AppPalette.warningSoftLight,
    error: AppPalette.error,
    errorContainer: AppPalette.errorSoftLight,
    info: AppPalette.info,
    infoContainer: AppPalette.infoSoftLight,
  );

  static const SmartBillThemeColors dark = SmartBillThemeColors(
    background: AppPalette.darkBackground,
    surface: AppPalette.darkSurface,
    elevatedSurface: AppPalette.darkElevatedSurface,
    primaryText: AppPalette.darkPrimaryText,
    secondaryText: AppPalette.darkSecondaryText,
    border: AppPalette.darkBorder,
    success: Color(0xFF4ADE80),
    successContainer: AppPalette.successSoftDark,
    warning: Color(0xFFFBBF24),
    warningContainer: AppPalette.warningSoftDark,
    error: Color(0xFFF87171),
    errorContainer: AppPalette.errorSoftDark,
    info: Color(0xFF60A5FA),
    infoContainer: AppPalette.infoSoftDark,
  );

  @override
  SmartBillThemeColors copyWith({
    Color? background,
    Color? surface,
    Color? elevatedSurface,
    Color? primaryText,
    Color? secondaryText,
    Color? border,
    Color? success,
    Color? successContainer,
    Color? warning,
    Color? warningContainer,
    Color? error,
    Color? errorContainer,
    Color? info,
    Color? infoContainer,
  }) {
    return SmartBillThemeColors(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      elevatedSurface: elevatedSurface ?? this.elevatedSurface,
      primaryText: primaryText ?? this.primaryText,
      secondaryText: secondaryText ?? this.secondaryText,
      border: border ?? this.border,
      success: success ?? this.success,
      successContainer: successContainer ?? this.successContainer,
      warning: warning ?? this.warning,
      warningContainer: warningContainer ?? this.warningContainer,
      error: error ?? this.error,
      errorContainer: errorContainer ?? this.errorContainer,
      info: info ?? this.info,
      infoContainer: infoContainer ?? this.infoContainer,
    );
  }

  @override
  SmartBillThemeColors lerp(ThemeExtension<SmartBillThemeColors>? other, double t) {
    if (other is! SmartBillThemeColors) return this;
    return SmartBillThemeColors(
      background: Color.lerp(background, other.background, t) ?? background,
      surface: Color.lerp(surface, other.surface, t) ?? surface,
      elevatedSurface: Color.lerp(elevatedSurface, other.elevatedSurface, t) ?? elevatedSurface,
      primaryText: Color.lerp(primaryText, other.primaryText, t) ?? primaryText,
      secondaryText: Color.lerp(secondaryText, other.secondaryText, t) ?? secondaryText,
      border: Color.lerp(border, other.border, t) ?? border,
      success: Color.lerp(success, other.success, t) ?? success,
      successContainer: Color.lerp(successContainer, other.successContainer, t) ?? successContainer,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      warningContainer: Color.lerp(warningContainer, other.warningContainer, t) ?? warningContainer,
      error: Color.lerp(error, other.error, t) ?? error,
      errorContainer: Color.lerp(errorContainer, other.errorContainer, t) ?? errorContainer,
      info: Color.lerp(info, other.info, t) ?? info,
      infoContainer: Color.lerp(infoContainer, other.infoContainer, t) ?? infoContainer,
    );
  }
}

extension SmartBillThemeContext on BuildContext {
  SmartBillThemeColors get sbColors =>
      Theme.of(this).extension<SmartBillThemeColors>() ?? SmartBillThemeColors.light;
}

abstract final class AppTheme {
  static ThemeData get lightTheme => _buildTheme(
        brightness: Brightness.light,
        colors: SmartBillThemeColors.light,
        primary: AppPalette.primary,
        secondary: AppPalette.secondary,
      );

  static ThemeData get darkTheme => _buildTheme(
        brightness: Brightness.dark,
        colors: SmartBillThemeColors.dark,
        primary: AppPalette.primaryLight,
        secondary: const Color(0xFF2DD4BF),
      );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required SmartBillThemeColors colors,
    required Color primary,
    required Color secondary,
  }) {
    final isDark = brightness == Brightness.dark;
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: primary,
      onPrimary: isDark ? const Color(0xFF0B1120) : Colors.white,
      secondary: secondary,
      onSecondary: isDark ? const Color(0xFF0B1120) : Colors.white,
      error: colors.error,
      onError: Colors.white,
      surface: colors.surface,
      onSurface: colors.primaryText,
      surfaceContainerHighest: colors.elevatedSurface,
      onSurfaceVariant: colors.secondaryText,
      outline: colors.border,
    );

    final textTheme = TextTheme(
      displaySmall: TextStyle(
        fontFamily: AppTypography.fontFamily,
        fontSize: AppTypography.displaySize,
        fontWeight: AppTypography.bold,
        color: colors.primaryText,
        letterSpacing: -0.5,
      ),
      headlineSmall: TextStyle(
        fontFamily: AppTypography.fontFamily,
        fontSize: AppTypography.headlineSize,
        fontWeight: AppTypography.semiBold,
        color: colors.primaryText,
        letterSpacing: -0.3,
      ),
      titleLarge: TextStyle(
        fontFamily: AppTypography.fontFamily,
        fontSize: AppTypography.titleSize,
        fontWeight: AppTypography.semiBold,
        color: colors.primaryText,
      ),
      titleMedium: TextStyle(
        fontFamily: AppTypography.fontFamily,
        fontSize: AppTypography.subtitleSize,
        fontWeight: AppTypography.semiBold,
        color: colors.primaryText,
      ),
      bodyLarge: TextStyle(
        fontFamily: AppTypography.fontFamily,
        fontSize: AppTypography.bodySize,
        fontWeight: AppTypography.regular,
        color: colors.primaryText,
      ),
      bodyMedium: TextStyle(
        fontFamily: AppTypography.fontFamily,
        fontSize: AppTypography.bodySize,
        fontWeight: AppTypography.regular,
        color: colors.secondaryText,
      ),
      bodySmall: TextStyle(
        fontFamily: AppTypography.fontFamily,
        fontSize: AppTypography.captionSize,
        fontWeight: AppTypography.regular,
        color: colors.secondaryText,
      ),
      labelLarge: TextStyle(
        fontFamily: AppTypography.fontFamily,
        fontSize: AppTypography.bodySize,
        fontWeight: AppTypography.semiBold,
        color: colors.primaryText,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: AppTypography.fontFamily,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.background,
      textTheme: textTheme,
      extensions: [colors],
      dividerTheme: DividerThemeData(
        color: colors.border,
        thickness: 1,
        space: 1,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.surface,
        foregroundColor: colors.primaryText,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
        shape: Border(
          bottom: BorderSide(color: colors.border, width: AppDimensions.cardBorderWidth),
        ),
      ),
      cardTheme: CardThemeData(
        color: colors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          side: BorderSide(color: colors.border, width: AppDimensions.cardBorderWidth),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.elevatedSurface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.sm),
          borderSide: BorderSide(color: colors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.sm),
          borderSide: BorderSide(color: colors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.sm),
          borderSide: BorderSide(color: primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.sm),
          borderSide: BorderSide(color: colors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.sm),
          borderSide: BorderSide(color: colors.error, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, AppDimensions.buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.sm),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, AppDimensions.buttonHeight),
          side: BorderSide(color: colors.border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.sm),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: AppDimensions.mobileBottomBarHeight,
        backgroundColor: colors.surface,
        indicatorColor: primary.withValues(alpha: 0.14),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
    );
  }
}
