import 'package:MoneyLog/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppTheme {
  // FONTS
  static const String mainFont = 'SF-Pro-Display';
  static const String subFont = 'Telegraf';

  // LIGHT COLOR SCHEME
  static const ColorScheme _lightColorScheme = ColorScheme.light(
    primary: AppColors.primaryLight,
    secondary: AppColors.secondaryLight,
    tertiary: AppColors.tertiaryLight,
    surface: AppColors.white,
    onSurface: AppColors.neutral900,
  );

  // DARK COLOR SCHEME
  static const ColorScheme _darkColorScheme = ColorScheme.dark(
    primary: AppColors.primaryDark,
    secondary: AppColors.secondaryDark,
    tertiary: AppColors.tertiaryDark,
    surface: AppColors.neutral850,
    onSurface: AppColors.neutral200,
  );

  // LIGHT THEME
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    fontFamily: mainFont,
    colorScheme: _lightColorScheme,
    scaffoldBackgroundColor: AppColors.neutral200,
    useMaterial3: true,
  );

  // DARK THEME
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    fontFamily: mainFont,
    colorScheme: _darkColorScheme,
    scaffoldBackgroundColor: AppColors.black,
    useMaterial3: true,
  );
}

/// Extension on BuildContext for clean, effortless access in UI.
extension ThemeContextExtension on BuildContext {
  /// Quick access to the active ColorScheme (e.g., `context.colors.surface`)
  ColorScheme get colors => Theme.of(this).colorScheme;

  /// Quick access to full ThemeData (e.g., `context.theme.scaffoldBackgroundColor`)
  ThemeData get theme => Theme.of(this);
  String get mainFont => AppTheme.mainFont;
  String get subFont => AppTheme.subFont;
}
