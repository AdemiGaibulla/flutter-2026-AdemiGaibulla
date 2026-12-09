import 'package:final_weekplate/features/meals/model/meal.dart';

List<Meal> filterMeals(List<Meal> meals, String category) {
  return meals
      .where((meal) => meal.category == category)
      .toList();
}