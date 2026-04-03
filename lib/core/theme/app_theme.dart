// lib/core/theme/app_theme.dart

import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    textTheme: AppTypography.textTheme,
    scaffoldBackgroundColor: kLightBackground,
    colorScheme: const ColorScheme.light(
      primary: kLightPrimary,
      onPrimary: kLightOnPrimary,
      primaryContainer: kLightPrimaryContainer,
      onPrimaryContainer: kLightOnPrimaryContainer,
      secondary: kLightSecondary,
      onSecondary: kLightOnSecondary,
      secondaryContainer: kLightSecondaryContainer,
      onSecondaryContainer: kLightOnSecondaryContainer,
      tertiary: kLightTertiary,
      onTertiary: kLightOnTertiary,
      error: kLightError,
      onError: kLightOnError,
      errorContainer: kLightErrorContainer,
      onErrorContainer: kLightOnErrorContainer,
      surface: kLightSurface,
      onSurface: kLightOnSurface,
      surfaceContainerHighest: kLightSurfaceVariant,
      onSurfaceVariant: kLightOnSurfaceVariant,
      outline: kLightOutline,
    ),
    // Perbaikan: Gunakan CardThemeData
    cardTheme: CardThemeData(
      color: kLightSurface,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    textTheme: AppTypography.textTheme,
    scaffoldBackgroundColor: kDarkBackground,
    colorScheme: const ColorScheme.dark(
      primary: kDarkPrimary,
      onPrimary: kDarkOnPrimary,
      primaryContainer: kDarkPrimaryContainer,
      onPrimaryContainer: kDarkOnPrimaryContainer,
      secondary: kDarkSecondary,
      onSecondary: kDarkOnSecondary,
      secondaryContainer: kDarkSecondaryContainer,
      onSecondaryContainer: kDarkOnSecondaryContainer,
      tertiary: kDarkTertiary,
      onTertiary: kDarkOnTertiary,
      error: kDarkError,
      onError: kDarkOnError,
      errorContainer: kDarkErrorContainer,
      onErrorContainer: kDarkOnErrorContainer,
      surface: kDarkSurface,
      onSurface: kDarkOnSurface,
      surfaceContainerHighest: kDarkSurfaceVariant,
      onSurfaceVariant: kDarkOnSurfaceVariant,
      outline: kDarkOutline,
    ),
    // Perbaikan: Gunakan CardThemeData dan .withValues
    cardTheme: CardThemeData(
      color: kDarkSurface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: kDarkOutline.withValues(alpha: 0.2)),
      ),
    ),
  );
}
