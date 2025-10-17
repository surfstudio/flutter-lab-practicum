import 'package:flutter/material.dart';

class LocaleNotifier extends ChangeNotifier {
  Locale? _locale;

  Locale? get locale => _locale;

  void changeLocale(Locale? newLocale) {
    if (_locale == newLocale) return;

    _locale = newLocale;
    notifyListeners();
  }
}
