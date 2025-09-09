import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider with ChangeNotifier {
  Locale? _locale;

  final List<Language> supportedLanguages = [
    Language('English', Locale('en')),
    Language('বাংলা', Locale('bn')),
  ];


  LanguageProvider([Locale? locale]) {
    _locale = locale;
  }


  Locale? get locale => _locale;

  void changeLanguage(Locale locale) async {
    _locale = locale;
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setString('local_lung', locale.languageCode);
    notifyListeners();
  }
}

class Language {
  final String language;
  final Locale locale;

  Language(this.language, this.locale);
}
