import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeDataProvider extends ChangeNotifier {
  bool isDarkMode = false;
  bool get getTheme => isDarkMode;
  ThemeDataProvider() {
    loadTheme();
  }
  void updateTheme({required bool value}) async {
    isDarkMode = value;
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('isDark', value);
    notifyListeners();
  }

  void loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    isDarkMode = prefs.getBool('isDark') ?? false;
    notifyListeners();
  }
}
