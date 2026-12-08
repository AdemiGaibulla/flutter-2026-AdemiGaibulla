import '../../../core/api/api_client.dart';
import '../../../core/errors/api_exception.dart';
import '../../meals/data/meal_repository.dart';
import '../model/planned_meal.dart';
import 'week_plan_repository.dart';

class ApiWeekPlanRepository implements WeekPlanRepository {
  final ApiClient _client;
  final MealRepository _mealRepository;

  ApiWeekPlanRepository(
      this._client,
      this._mealRepository,
      );

  @override
  Future<List<PlannedMeal>> getWeekPlan() async {
    final data = await _client.get('/weekPlans');

    if (data is! List) {
      throw const BadResponseException();
    }

    List<PlannedMeal> result = [];

    for (final item in data) {
      if (item is! Map<String, dynamic>) {
        throw const BadResponseException();
      }

      final mealId = item['mealId'].toString();

      final meal = await _mealRepository.getMealById(mealId);

      result.add(
        PlannedMeal(
          id: item['id'].toString(),
          meal: meal,
          date: item['date'].toString(),
          mealType: item['mealType'].toString(),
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
    await _client.post(
      '/weekPlans',
      body: {
        'mealId': mealId,
        'date': date,
        'mealType': mealType,
      },
    );
  }

  @override
  Future<void> updateMeal({
    required String id,
    required String mealId,
    required String date,
    required String mealType,
  }) async {
    await _client.put(
      '/weekPlans/$id',
      body: {
        'mealId': mealId,
        'date': date,
        'mealType': mealType,
      },
    );
  }

  @override
  Future<void> deleteMeal(String id) async {
    await _client.delete('/weekPlans/$id');
  }
}