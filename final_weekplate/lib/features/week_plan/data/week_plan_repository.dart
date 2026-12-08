import '../model/planned_meal.dart';

abstract class WeekPlanRepository {
  Future<List<PlannedMeal>> getWeekPlan();

  Future<void> addMeal({
    required String mealId,
    required String date,
    required String mealType,
  });

  Future<void> updateMeal({
    required String id,
    required String mealId,
    required String date,
    required String mealType,
  });

  Future<void> deleteMeal(String id);
}
