import 'package:flutter_test/flutter_test.dart';

import 'package:final_weekplate/features/meals/data/fake_meal_repository.dart';
import 'package:final_weekplate/features/meals/state/meals_notifier.dart';

void main() {
  late MealsNotifier notifier;

  setUp(() {
    notifier = MealsNotifier(FakeMealRepository());
  });

  tearDown(() {
    notifier.dispose();
  });

  test('loads meals successfully', () async {
    await notifier.loadMeals();

    expect(notifier.meals.isNotEmpty, true);
    expect(notifier.isLoading, false);
    expect(notifier.errorMessage, null);
  });

  test('searches meals by name', () async {
    notifier.searchMeals('Chicken');

    await Future.delayed(const Duration(milliseconds: 500));

    expect(notifier.meals.length, 1);
    expect(notifier.meals.first.name, 'Chicken Teriyaki');
    expect(notifier.isLoading, false);
  });

  test('loads meal details by id', () async {
    final meal = await notifier.getMealById('1');

    expect(meal, isNotNull);
    expect(meal!.name, 'Chicken Teriyaki');
  });

  test('returns null when meal does not exist', () async {
    final meal = await notifier.getMealById('999');

    expect(meal, null);
    expect(notifier.errorMessage, isNotNull);
  });
}
