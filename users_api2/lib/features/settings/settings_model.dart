import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsModel extends ChangeNotifier {
  SettingsModel({
    required this.prefs,
    required this.darkMode,
    required this.city,
  });
  final SharedPreferencesAsync prefs;
  bool darkMode;
  String? city;

  Future<void> setDark(bool v) async {
    darkMode = v;
    notifyListeners();
    await prefs.setBool('darkMode', v);
  }

  Future<void> setCity(String? c) async {
    city = c;
    notifyListeners();

    if (c == null) {
      await prefs.remove('city');
    } else {
      await prefs.setString('city', c);
    }
  }
}
