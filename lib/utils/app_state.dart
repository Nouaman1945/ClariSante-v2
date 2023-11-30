import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  ThemeData _themeData = ThemeData.light(); // Default theme
  Locale _appLocale = Locale('en'); // Default language

  ThemeData get themeData => _themeData;
  Locale get appLocale => _appLocale;

  void setThemeData(ThemeData themeData) {
    _themeData = themeData;
    notifyListeners();
  }

  void setAppLocale(Locale locale) {
    _appLocale = locale;
    notifyListeners();
  }
}
