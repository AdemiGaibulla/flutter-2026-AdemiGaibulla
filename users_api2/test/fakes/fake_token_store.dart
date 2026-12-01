import 'package:users_api2/core/storage/token_store.dart';

class FakeTokenStore implements TokenStore {
  @override
  Future<String?> readToken() async => null;
}
