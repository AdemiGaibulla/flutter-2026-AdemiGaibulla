import '../../meals/model/meal.dart';

class PlannedMeal {
  final String id;
  final Meal meal;
  final String date;
  final String mealType;

  PlannedMeal({
    required this.id,
    required this.meal,
    required this.date,
    required this.mealType,
  });
}
