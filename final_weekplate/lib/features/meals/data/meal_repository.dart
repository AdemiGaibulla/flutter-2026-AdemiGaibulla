import '../model/meal.dart';

abstract class MealRepository {
  Future<List<Meal>> getMeals(String search);
  Future<Meal> getMealById(String id);
}
