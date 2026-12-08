import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../core/api/api_client.dart';
import '../core/config/env.dart';
import '../core/storage/secure_store.dart';
import '../core/storage/fake_secure_store.dart';
import '../core/storage/token_store.dart';

import '../features/auth/data/fake_auth_repository.dart';
import '../features/auth/state/auth_notifier.dart';
import '../features/auth/presentation/auth_gate.dart';

import '../features/meals/data/meal_repository.dart';
import '../features/meals/data/api_meal_repository.dart';
import '../features/meals/data/fake_meal_repository.dart';
import '../features/meals/state/meals_notifier.dart';

import 'app_theme.dart';
import 'app_localizations.dart';
import '../features/week_plan/data/week_plan_repository.dart';
import '../features/week_plan/data/fake_week_plan_repository.dart';
import '../features/week_plan/data/api_week_plan_repository.dart';
import '../features/week_plan/state/week_plan_notifier.dart';

import 'main_screen.dart';
import '../core/storage/file_cache.dart';

class WeekPlateApp extends StatefulWidget {
  const WeekPlateApp({super.key});

  @override
  State<WeekPlateApp> createState() => _WeekPlateAppState();
}

class _WeekPlateAppState extends State<WeekPlateApp> {
  Locale _locale = const Locale('en');
  ThemeMode _themeMode = ThemeMode.light;

  late final ApiClient _apiClient;
  late final ApiClient _planApiClient;
  late final AuthNotifier _authNotifier;
  late final MealsNotifier _mealsNotifier;
  late final WeekPlanNotifier _weekPlanNotifier;

  @override
  void initState() {
    super.initState();

    TokenStore tokenStore;

    if (Env.useFakes) {
      tokenStore = FakeSecureStore();
    } else {
      tokenStore = SecureStore();
    }

    _authNotifier = AuthNotifier(
      repository: FakeAuthRepository(),
      tokenStore: tokenStore,
    );

    _apiClient = ApiClient(baseUrl: Env.mealsHost);

    _planApiClient = ApiClient(baseUrl: Env.planHost);

    MealRepository mealRepository;

    if (Env.useFakes) {
      mealRepository = FakeMealRepository();
    } else {
      mealRepository = ApiMealRepository(_apiClient, FileCache());
    }

    _mealsNotifier = MealsNotifier(mealRepository);

    WeekPlanRepository weekPlanRepository;

    if (Env.useFakes) {
      weekPlanRepository = FakeWeekPlanRepository(mealRepository);
    } else {
      weekPlanRepository = ApiWeekPlanRepository(
        _planApiClient,
        mealRepository,
      );
    }

    _weekPlanNotifier = WeekPlanNotifier(weekPlanRepository);
  }

  void changeLanguage(String languageCode) {
    setState(() {
      _locale = Locale(languageCode);
    });
  }

  void changeTheme(ThemeMode themeMode) {
    setState(() {
      _themeMode = themeMode;
    });
  }

  @override
  void dispose() {
    _authNotifier.dispose();
    _mealsNotifier.dispose();
    _apiClient.close();
    _planApiClient.close();
    _weekPlanNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WeekPlate',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      locale: _locale,
      supportedLocales: const [Locale('en'), Locale('ru'), Locale('kk')],
      localizationsDelegates: const [
        AppLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: AuthGate(
        notifier: _authNotifier,
        homeScreen: MainScreen(
          mealsNotifier: _mealsNotifier,
          weekPlanNotifier: _weekPlanNotifier,
          authNotifier: _authNotifier,
          locale: _locale,
          themeMode: _themeMode,
          onLanguageChanged: changeLanguage,
          onThemeChanged: changeTheme,
        ),
      ),
    );
  }
}
