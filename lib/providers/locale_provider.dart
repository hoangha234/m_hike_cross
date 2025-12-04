import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider with ChangeNotifier {
  static const LOCALE_KEY = "LOCALE_KEY";
  Locale? _locale;

  Locale? get locale => _locale;

  LocaleProvider() {
    _loadLocale();
  }

  void setLocale(Locale newLocale) {
    if (newLocale != _locale) {
      _locale = newLocale;
      _saveLocale(newLocale.languageCode);
      notifyListeners();
    }
  }

  void _saveLocale(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(LOCALE_KEY, languageCode);
  }

  void _loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    String? languageCode = prefs.getString(LOCALE_KEY);
    if (languageCode != null) {
      _locale = Locale(languageCode);
    }
    notifyListeners();
  }

  void clearLocale() {
    _locale = null;
    _saveLocale(''); // Or remove the key
    notifyListeners();
  }
}
