import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:users_api2/features/users/users_screen.dart';
import 'package:users_api2/features/users/users_model.dart';
import 'package:users_api2/features/settings/settings_model.dart';
import 'package:users_api2/features/auth/auth_model.dart';
import 'package:users_api2/core/storage/secure_store.dart';

import '../../fakes/fake_user_repository.dart';

import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

Widget buildTestApp(UsersModel usersModel) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<UsersModel>.value(value: usersModel),
      ChangeNotifierProvider<SettingsModel>(
        create: (_) => SettingsModel(
          prefs: SharedPreferencesAsync(),
          darkMode: false,
          city: null,
        ),
      ),
      ChangeNotifierProvider<AuthModel>(
        create: (_) => AuthModel(store: SecureStore(), hasToken: true),
      ),
    ],
    child: const MaterialApp(home: UsersScreen()),
  );
}

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  tearDown(() {
    SharedPreferencesAsyncPlatform.instance = null;
  });
  group('UsersScreen', () {
    testWidgets('shows offline error', (tester) async {
      final repo = FakeUserRepository(fail: true);
      final model = UsersModel(repo);

      await model.load();

      await tester.pumpWidget(buildTestApp(model));

      expect(find.text('No internet connection'), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);
    });

    testWidgets('Retry loads users after connection is restored', (
      tester,
    ) async {
      final repo = FakeUserRepository(fail: true);
      final model = UsersModel(repo);

      await model.load();

      await tester.pumpWidget(buildTestApp(model));

      repo.fail = false;

      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      expect(find.text('Alex Johnson'), findsOneWidget);
      expect(find.text('No internet connection'), findsNothing);
    });
  });
}
