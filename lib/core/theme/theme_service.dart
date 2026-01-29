import 'package:aurora/core/use_cases/get_dark_mode_use_case.dart';
import 'package:aurora/core/use_cases/set_dark_mode_use_case.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ThemeService extends ChangeNotifier {
  ThemeService(this._getDarkModeUseCase, this._setDarkModeUseCase) {
    _loadThemeMode();
  }

  final GetDarkModeUseCase _getDarkModeUseCase;
  final SetDarkModeUseCase _setDarkModeUseCase;

  bool? get isDarkModeOverride => _isDarkModeOverride;

  ThemeMode get themeMode => _themeMode;

  bool? _isDarkModeOverride;
  ThemeMode _themeMode = ThemeMode.dark;

  Future<void> _loadThemeMode() async {
    final savedDarkMode = await _getDarkModeUseCase();
    if (savedDarkMode != null) {
      _isDarkModeOverride = savedDarkMode;
      _themeMode = savedDarkMode ? ThemeMode.dark : ThemeMode.light;
    } else {
      _isDarkModeOverride = null;
      _themeMode = ThemeMode.dark;
    }
    notifyListeners();
  }

  Future<void> setDarkMode(bool isDark) async {
    await _setDarkModeUseCase(isDark);
    _isDarkModeOverride = isDark;
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  bool isDarkMode() {
    if (_isDarkModeOverride != null) {
      return _isDarkModeOverride!;
    }
    return true;
  }
}
