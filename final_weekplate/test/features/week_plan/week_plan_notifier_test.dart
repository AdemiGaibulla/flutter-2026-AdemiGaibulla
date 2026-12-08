import 'package:flutter_test/flutter_test.dart';

import 'package:final_weekplate/features/meals/data/fake_meal_repository.dart';
import 'package:final_weekplate/features/week_plan/data/fake_week_plan_repository.dart';
import 'package:final_weekplate/features/week_plan/state/week_plan_notifier.dart';

void main() {
  late WeekPlanNotifier notifier;

  setUp(() {
    final mealRepository = FakeMealRepository();

    final planRepository = FakeWeekPlanRepository(mealRepository);

    notifier = WeekPlanNotifier(planRepository);
  });

  tearDown(() {
    notifier.dispose();
  });

  test('starts with an empty week plan', () async {
    await notifier.loadWeekPlan();

    expect(notifier.plans, isEmpty);
    expect(notifier.isLoading, false);
  });

  test('adds a meal to the week plan', () async {
    await notifier.addMeal(
      mealId: '1',
      date: '2026-12-08',
      mealType: 'Breakfast',
    );

    expect(notifier.plans.length, 1);
    expect(notifier.plans.first.meal.name, 'Chicken Teriyaki');
    expect(notifier.plans.first.mealType, 'Breakfast');
  });

  test('updates a planned meal', () async {
    await notifier.addMeal(
      mealId: '1',
      date: '2026-12-08',
      mealType: 'Breakfast',
    );

    final planId = notifier.plans.first.id;

    await notifier.updateMeal(
      id: planId,
      mealId: '2',
      date: '2026-12-09',
      mealType: 'Lunch',
    );

    expect(notifier.plans.length, 1);
    expect(notifier.plans.first.meal.name, 'Beef and Mustard Pie');
    expect(notifier.plans.first.date, '2026-12-09');
    expect(notifier.plans.first.mealType, 'Lunch');
  });

  test('deletes a planned meal', () async {
    await notifier.addMeal(
      mealId: '1',
      date: '2026-12-08',
      mealType: 'Breakfast',
    );

    final planId = notifier.plans.first.id;

    await notifier.deleteMeal(planId);

    expect(notifier.plans, isEmpty);
  });
}
