import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:users_api2/core/api/api_client.dart';

class SettingsModel extends ChangeNotifier {
  SettingsModel({
    required this.prefs,
    required this.darkMode,
    required this.city,
    required this.api,
    required this.host,
  });
  final SharedPreferencesAsync prefs;
  bool darkMode;
  String? city;
  final ApiClient api;
  String host;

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

  Future<void> setHost(String value) async {
    host = value;
    api.host = value;
    notifyListeners();
    await prefs.setString('apiHost', value);
  }
}
