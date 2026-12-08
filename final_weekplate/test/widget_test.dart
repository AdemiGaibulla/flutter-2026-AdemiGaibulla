import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:final_weekplate/core/storage/fake_secure_store.dart';
import 'package:final_weekplate/features/auth/data/auth_repository.dart';
import 'package:final_weekplate/features/auth/state/auth_notifier.dart';
import 'package:final_weekplate/features/auth/presentation/auth_gate.dart';
import 'package:final_weekplate/features/auth/presentation/login_screen.dart';
import 'package:final_weekplate/app/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:final_weekplate/features/meals/data/fake_meal_repository.dart';
import 'package:final_weekplate/features/meals/state/meals_notifier.dart';
import 'package:final_weekplate/features/meals/presentation/meals_screen.dart';

import 'package:final_weekplate/features/week_plan/data/fake_week_plan_repository.dart';
import 'package:final_weekplate/features/week_plan/state/week_plan_notifier.dart';
import 'package:final_weekplate/features/week_plan/presentation/week_plan_screen.dart';
import 'package:final_weekplate/features/profile/presentation/profile_screen.dart';

class TestAuthRepository implements AuthRepository {
  @override
  Future<String> login(String email, String password) async {
    return 'test_token';
  }
}

Widget createTestApp(AuthNotifier notifier) {
  return MaterialApp(
    locale: const Locale('en'),
    localizationsDelegates: const [
      AppLocalizationsDelegate(),
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: const [Locale('en'), Locale('ru'), Locale('kk')],
    home: AuthGate(
      notifier: notifier,
      homeScreen: const Scaffold(body: Text('Home')),
    ),
  );
}

void main() {
  testWidgets('shows loading indicator while checking authentication', (
    tester,
  ) async {
    final notifier = AuthNotifier(
      repository: TestAuthRepository(),
      tokenStore: FakeSecureStore(),
    );

    await tester.pumpWidget(createTestApp(notifier));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pumpAndSettle();
    notifier.dispose();
  });

  testWidgets('shows login screen when user is not authenticated', (
    tester,
  ) async {
    final notifier = AuthNotifier(
      repository: TestAuthRepository(),
      tokenStore: FakeSecureStore(),
    );

    await tester.pumpWidget(createTestApp(notifier));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);

    notifier.dispose();
  });

  testWidgets('shows home screen when token exists', (tester) async {
    final store = FakeSecureStore();
    await store.saveToken('saved_token');

    final notifier = AuthNotifier(
      repository: TestAuthRepository(),
      tokenStore: store,
    );

    await tester.pumpWidget(createTestApp(notifier));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);

    notifier.dispose();
  });

  testWidgets('shows meals list', (tester) async {
    final notifier = MealsNotifier(FakeMealRepository());

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizationsDelegate(),
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en'),
          Locale('ru'),
          Locale('kk'),
        ],
        home: MealsScreen(notifier: notifier),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Chicken Teriyaki'), findsOneWidget);

    notifier.dispose();
  });

  testWidgets('shows week plan screen', (tester) async {
    final mealRepository = FakeMealRepository();

    final mealsNotifier = MealsNotifier(mealRepository);
    final weekPlanNotifier = WeekPlanNotifier(
      FakeWeekPlanRepository(mealRepository),
    );

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizationsDelegate(),
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en'),
          Locale('ru'),
          Locale('kk'),
        ],
        home: WeekPlanScreen(
          notifier: weekPlanNotifier,
          mealsNotifier: mealsNotifier,
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.add), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);

    mealsNotifier.dispose();
    weekPlanNotifier.dispose();
  });

  testWidgets('shows profile screen and opens settings', (tester) async {
    bool settingsOpened = false;

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizationsDelegate(),
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en'),
          Locale('ru'),
          Locale('kk'),
        ],
        home: ProfileScreen(
          onOpenSettings: () {
            settingsOpened = true;
          },
        ),
      ),
    );

    expect(find.text('WeekPlate User'), findsOneWidget);
    expect(find.byIcon(Icons.person), findsOneWidget);

    await tester.tap(find.byIcon(Icons.settings));
    expect(settingsOpened, isTrue);
  });
}
