import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(
      context,
      AppLocalizations,
    )!;
  }

  static const Map<String, Map<String, String>> _texts = {
    'en': {
      'appName': 'WeekPlate',
      'home': 'Home',
      'weekPlan': 'Week Plan',
      'profile': 'Profile',
      'settings': 'Settings',
      'language': 'Language',
      'theme': 'Theme',
      'logout': 'Log out',
    },
    'ru': {
      'appName': 'WeekPlate',
      'home': 'Главная',
      'weekPlan': 'План на неделю',
      'profile': 'Профиль',
      'settings': 'Настройки',
      'language': 'Язык',
      'theme': 'Тема',
      'logout': 'Выйти',
    },
    'kk': {
      'appName': 'WeekPlate',
      'home': 'Басты бет',
      'weekPlan': 'Апталық жоспар',
      'profile': 'Профиль',
      'settings': 'Баптаулар',
      'language': 'Тіл',
      'theme': 'Тақырып',
      'logout': 'Шығу',
    },
  };

  String get(String key) {
    final language = _texts[locale.languageCode];

    if (language == null) {
      return _texts['en']![key] ?? key;
    }

    return language[key] ?? key;
  }
}

class AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ru', 'kk'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(
      AppLocalizations(locale),
    );
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) {
    return false;
  }
}
