import 'package:flutter/material.dart';

import '../../../core/storage/token_store.dart';
import '../data/auth_repository.dart';

class AuthNotifier extends ChangeNotifier {
  final AuthRepository _repository;
  final TokenStore _tokenStore;

  AuthNotifier({
    required this._repository,
    required this._tokenStore,
  });

  bool isLoading = true;
  bool isAuthenticated = false;
  String? errorMessage;

  Future<void> checkAuth() async {
    final token = await _tokenStore.getToken();

    if (token != null) {
      isAuthenticated = true;
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final token = await _repository.login(email, password);

      await _tokenStore.saveToken(token);

      isAuthenticated = true;
    } catch (e) {
      errorMessage = 'Login failed. Please try again.';
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> logout() async {
    await _tokenStore.deleteToken();

    isAuthenticated = false;
    errorMessage = null;

    notifyListeners();
  }
}