import 'package:aurora/core/theme/theme_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

abstract class AppColors {
  const AppColors._();

  static AppColorsTheme of(BuildContext context) => AppColorsTheme(context);

  /// Use this in event handlers or callbacks where you don't want to listen to changes
  static AppColorsTheme ofNoListen(BuildContext context) =>
      AppColorsTheme(context, listen: false);

  static const Color _white = Color(0xFFFFFFFF);
  static const Color _black = Color(0xFF101014);

  static const Color _lightDestructive = Color(0xFFC84B31);
  static const Color _lightDestructiveForeground = Color(0xFFFFFFFF);

  static const Color _darkDestructive = Color(0xFFE84A3D);
  static const Color _darkDestructiveForeground = Color(0xFFFFFFFF);

  static const Color _lightWarning = Color(0xFFFF9800);
  static const Color _lightWarningForeground = Color(0xFFFFFFFF);

  static const Color _darkWarning = Color(0xFFFFA726);
  static const Color _darkWarningForeground = Color(0xFF000000);
}

class AppColorsTheme {
  AppColorsTheme(this.context, {this.listen = true});

  final BuildContext context;
  final bool listen;

  ThemeService get _themeService =>
      Provider.of<ThemeService>(context, listen: listen);

  bool get isDark => _themeService.isDarkMode();

  Color get white => AppColors._white;

  Color get black => AppColors._black;

  Color get primary => isDark ? white : black;

  Color get primaryInverted => isDark ? black : white;

  Color get background => isDark ? black : white;

  Color get destructive =>
      isDark ? AppColors._darkDestructive : AppColors._lightDestructive;

  Color get destructiveForeground => isDark
      ? AppColors._darkDestructiveForeground
      : AppColors._lightDestructiveForeground;

  Color get warning =>
      isDark ? AppColors._darkWarning : AppColors._lightWarning;

  Color get warningForeground => isDark
      ? AppColors._darkWarningForeground
      : AppColors._lightWarningForeground;
}
