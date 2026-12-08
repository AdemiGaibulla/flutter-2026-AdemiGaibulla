import 'package:flutter/material.dart';

import '../features/meals/state/meals_notifier.dart';
import '../features/meals/presentation/meals_screen.dart';
import '../features/week_plan/state/week_plan_notifier.dart';
import '../features/week_plan/presentation/week_plan_screen.dart';

class MainScreen extends StatefulWidget {
  final MealsNotifier mealsNotifier;
  final WeekPlanNotifier weekPlanNotifier;

  const MainScreen({
    super.key,
    required this.mealsNotifier,
    required this.weekPlanNotifier,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          MealsScreen(notifier: widget.mealsNotifier),
          WeekPlanScreen(
            notifier: widget.weekPlanNotifier,
            mealsNotifier: widget.mealsNotifier,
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
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.restaurant_menu),
            label: 'Meals',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month),
            label: 'Week Plan',
          ),
        ],
      ),
    );
  }
}
