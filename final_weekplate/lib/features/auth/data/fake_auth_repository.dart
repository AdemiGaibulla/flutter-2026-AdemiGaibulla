import 'auth_repository.dart';

class FakeAuthRepository implements AuthRepository {
  @override
  Future<String> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email and password are required');
    }

    return 'fake_weekplate_token';
  }
}
