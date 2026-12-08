import '../model/meal.dart';

abstract class MealRepository {
  bool get isStale;

  Future<List<Meal>> getMeals(String search);

  Future<Meal> getMealById(String id);
}
