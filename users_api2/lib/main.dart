import 'package:provider/provider.dart';

import 'core/api/api_client.dart';
import 'features/users/http_user_repository.dart';
import 'features/users/users_model.dart';
import 'features/users/users_screen.dart';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'features/settings/settings_model.dart';
import 'features/auth/auth_model.dart';
import 'core/storage/secure_store.dart';
import 'features/users/user_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = SharedPreferencesAsync();

  final darkMode = await prefs.getBool('darkMode') ?? false;
  final city = await prefs.getString('city');

  final secureStore = SecureStore();
  final token = await secureStore.readToken();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) {
            final api = ApiClient(secureStore: secureStore);

            final UserRepository repo = HttpUserRepository(api);

            final model = UsersModel(repo);

            model.load();
            return model;
          },
        ),
        ChangeNotifierProvider(
          create: (_) =>
              SettingsModel(prefs: prefs, darkMode: darkMode, city: city),
        ),
        ChangeNotifierProvider(
          create: (_) => AuthModel(store: secureStore, hasToken: token != null),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Users API',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),

      darkTheme: ThemeData(brightness: Brightness.dark, useMaterial3: true),

      themeMode: context.watch<SettingsModel>().darkMode
          ? ThemeMode.dark
          : ThemeMode.light,

      home: const UsersScreen(),
    );
  }
}
