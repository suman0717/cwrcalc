import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = true;
  SharedPreferences _prefs;

  bool get isDarkMode => _isDarkMode;

  ThemeProvider() {
    _loadThemePreference();
  }

  void _loadThemePreference() async {
    _prefs = await SharedPreferences.getInstance();
    _isDarkMode = _prefs.getBool('isDarkMode') ?? true;
    notifyListeners();
  }

  void toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    if (_prefs != null) {
      await _prefs.setBool('isDarkMode', _isDarkMode);
    }
    notifyListeners();
  }

  void setTheme(bool isDark) async {
    _isDarkMode = isDark;
    if (_prefs != null) {
      await _prefs.setBool('isDarkMode', _isDarkMode);
    }
    notifyListeners();
  }
}
