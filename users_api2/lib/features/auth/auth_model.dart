import 'package:flutter/foundation.dart';
import 'package:users_api2/core/storage/secure_store.dart';

class AuthModel extends ChangeNotifier {
  AuthModel({required this.store, required bool hasToken})
    : _signedIn = hasToken;

  final SecureStore store;
  bool _signedIn;

  bool get signedIn => _signedIn;

  Future<void> login(String email, String password) async {
    if (password.length < 8) {
      throw Exception('Password must be at least 8 characters');
    }

    await Future.delayed(const Duration(seconds: 1));

    final token = 'tok_${email.hashCode}';

    await store.saveToken(token);

    _signedIn = true;
    notifyListeners();
  }

  Future<void> logout() async {
    await store.clear();
    _signedIn = false;
    notifyListeners();
  }
}
