import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

// Holds the theme (light / dark) and the language (English / Arabic).
class SettingsProvider extends ChangeNotifier {
  SettingsProvider(this.locale);

  Locale locale;
  bool isDark = false;

  bool get isArabic => locale.languageCode == 'ar';

  void changeTheme(bool value) {
    isDark = value;
    notifyListeners();
  }

  Future<void> changeLanguage(BuildContext context) async {
    final newLocale = isArabic ? const Locale('en') : const Locale('ar');
    // easy_localization loads the right JSON file and remembers the choice.
    await context.setLocale(newLocale);
    locale = newLocale;
    notifyListeners();
  }
}
