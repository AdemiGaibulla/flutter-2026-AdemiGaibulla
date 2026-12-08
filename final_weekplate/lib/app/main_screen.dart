import 'package:flutter/material.dart';

import 'app_localizations.dart';
import '../features/meals/state/meals_notifier.dart';
import '../features/meals/presentation/meals_screen.dart';
import '../features/week_plan/state/week_plan_notifier.dart';
import '../features/week_plan/presentation/week_plan_screen.dart';
import '../features/auth/state/auth_notifier.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/profile/presentation/settings_screen.dart';

class MainScreen extends StatefulWidget {
  final MealsNotifier mealsNotifier;
  final WeekPlanNotifier weekPlanNotifier;
  final AuthNotifier authNotifier;
  final Locale locale;
  final ThemeMode themeMode;
  final ValueChanged<String> onLanguageChanged;
  final ValueChanged<ThemeMode> onThemeChanged;

  const MainScreen({
    super.key,
    required this.mealsNotifier,
    required this.weekPlanNotifier,
    required this.authNotifier,
    required this.locale,
    required this.themeMode,
    required this.onLanguageChanged,
    required this.onThemeChanged,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          MealsScreen(notifier: widget.mealsNotifier),
          WeekPlanScreen(
            notifier: widget.weekPlanNotifier,
            mealsNotifier: widget.mealsNotifier,
          ),
          ProfileScreen(
            onOpenSettings: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return SettingsScreen(
                      authNotifier: widget.authNotifier,
                      locale: widget.locale,
                      themeMode: widget.themeMode,
                      onLanguageChanged: widget.onLanguageChanged,
                      onThemeChanged: widget.onThemeChanged,
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.restaurant_menu),
            label: texts.get('home'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.calendar_month),
            label: texts.get('weekPlan'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.person),
            label: texts.get('profile'),
          ),
        ],
      ),
    );
  }
}
