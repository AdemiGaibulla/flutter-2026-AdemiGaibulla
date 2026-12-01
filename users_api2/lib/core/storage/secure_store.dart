import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'token_store.dart';

class SecureStore implements TokenStore {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<void> saveToken(String token) async {
    await _storage.write(key: 'auth_token', value: token);
  }

  @override
  Future<String?> readToken() async {
    return await _storage.read(key: 'auth_token');
  }

  Future<void> clear() async {
    await _storage.delete(key: 'auth_token');
  }
}
