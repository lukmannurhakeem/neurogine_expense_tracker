import 'package:apps_expense_tracker/service/local_storage_service.dart';
import 'package:flutter/material.dart';



class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  bool _isInitialized = false;

  ThemeMode get themeMode => _themeMode;
  bool get isInitialized => _isInitialized;

  bool get isDarkMode {
    if (_themeMode == ThemeMode.system) {
      final brightness =
          WidgetsBinding.instance.platformDispatcher.platformBrightness;
      return brightness == Brightness.dark;
    }
    return _themeMode == ThemeMode.dark;
  }

  /// Call once, right after provider creation, to restore the saved
  /// preference. Kept separate from the constructor so it can be awaited
  /// or fired-and-forgotten depending on your app's startup flow.
  Future<void> init() async {
    final savedValue = LocalStorageService.getString(
      LocalStorageConstant.themeMode,
    );
    _themeMode = _themeModeFromString(savedValue);
    _isInitialized = true;
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    await LocalStorageService.setString(LocalStorageConstant.themeMode, mode.name);
  }

  Future<void> toggleTheme() async {
    final next = isDarkMode ? ThemeMode.light : ThemeMode.dark;
    await setThemeMode(next);
  }

  ThemeMode _themeModeFromString(String value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }
}