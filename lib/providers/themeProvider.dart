import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider with ChangeNotifier {
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  ThemeMode get themeMode => isDarkMode ? ThemeMode.dark : ThemeMode.light;

  ThemeProvider([bool? isDarkMode]) {
    _isDarkMode = isDarkMode!;
  }

  void toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setBool('isDarkMode', _isDarkMode);
    notifyListeners();
  }
}
