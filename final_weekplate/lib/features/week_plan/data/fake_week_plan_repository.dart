import '../model/planned_meal.dart';
import 'week_plan_repository.dart';
import '../../meals/data/meal_repository.dart';

class FakeWeekPlanRepository implements WeekPlanRepository {
  final MealRepository _mealRepository;

  final List<Map<String, String>> _plans = [];

  int _nextId = 1;

  FakeWeekPlanRepository(this._mealRepository);

  @override
  Future<List<PlannedMeal>> getWeekPlan() async {
    List<PlannedMeal> result = [];

    for (final plan in _plans) {
      final meal = await _mealRepository.getMealById(
        plan['mealId']!,
      );

      result.add(
        PlannedMeal(
          id: plan['id']!,
          meal: meal,
          date: plan['date']!,
          mealType: plan['mealType']!,
        ),
      );
    }

    return result;
  }

  @override
  Future<void> addMeal({
    required String mealId,
    required String date,
    required String mealType,
  }) async {
    _plans.add({
      'id': _nextId.toString(),
      'mealId': mealId,
      'date': date,
      'mealType': mealType,
    });

    _nextId++;
  }

  @override
  Future<void> updateMeal({
    required String id,
    required String mealId,
    required String date,
    required String mealType,
  }) async {
    for (final plan in _plans) {
      if (plan['id'] == id) {
        plan['mealId'] = mealId;
        plan['date'] = date;
        plan['mealType'] = mealType;
        return;
      }
    }
  }

  @override
  Future<void> deleteMeal(String id) async {
    _plans.removeWhere((plan) => plan['id'] == id);
  }
}