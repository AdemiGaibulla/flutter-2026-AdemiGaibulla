import 'package:flutter_test/flutter_test.dart';

import 'package:final_weekplate/core/storage/fake_secure_store.dart';
import 'package:final_weekplate/features/auth/data/auth_repository.dart';
import 'package:final_weekplate/features/auth/state/auth_notifier.dart';

class TestAuthRepository implements AuthRepository {
  @override
  Future<String> login(String email, String password) async {
    return 'test_token';
  }
}

void main() {
  late FakeSecureStore tokenStore;
  late AuthNotifier notifier;

  setUp(() {
    tokenStore = FakeSecureStore();

    notifier = AuthNotifier(
      repository: TestAuthRepository(),
      tokenStore: tokenStore,
    );
  });

  tearDown(() {
    notifier.dispose();
  });

  test('starts unauthenticated when token does not exist', () async {
    await notifier.checkAuth();

    expect(notifier.isAuthenticated, false);
    expect(notifier.isLoading, false);
  });

  test('restores authentication when token exists', () async {
    await tokenStore.saveToken('saved_token');

    await notifier.checkAuth();

    expect(notifier.isAuthenticated, true);
    expect(notifier.isLoading, false);
  });

  test('login saves token and authenticates user', () async {
    await notifier.login('test@example.com', 'password');

    expect(notifier.isAuthenticated, true);
    expect(await tokenStore.getToken(), 'test_token');
    expect(notifier.isLoading, false);
  });

  test('logout deletes token and clears authentication', () async {
    await tokenStore.saveToken('saved_token');
    await notifier.checkAuth();

    await notifier.logout();

    expect(notifier.isAuthenticated, false);
    expect(await tokenStore.getToken(), null);
  });
}
