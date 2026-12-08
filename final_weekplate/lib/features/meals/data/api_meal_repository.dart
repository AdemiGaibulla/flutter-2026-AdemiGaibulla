import '../../../core/api/api_client.dart';
import '../../../core/errors/api_exception.dart';
import '../model/meal.dart';
import 'meal_repository.dart';

class ApiMealRepository implements MealRepository {
  final ApiClient _client;

  ApiMealRepository(this._client);

  @override
  Future<List<Meal>> getMeals(String search) async {
    String query = search;

    if (query.isEmpty) {
      query = 'a';
    }

    final data = await _client.get(
      '/search.php?s=${Uri.encodeQueryComponent(query)}',
    );

    if (data is! Map<String, dynamic>) {
      throw const BadResponseException();
    }

    final mealsData = data['meals'];

    if (mealsData == null) {
      return [];
    }

    if (mealsData is! List) {
      throw const BadResponseException();
    }

    List<Meal> meals = [];

    for (final item in mealsData) {
      if (item is Map<String, dynamic>) {
        meals.add(Meal.fromJson(item));
      }
    }

    return meals;
  }

  @override
  Future<Meal> getMealById(String id) async {
    final data = await _client.get(
      '/lookup.php?i=${Uri.encodeQueryComponent(id)}',
    );

    if (data is! Map<String, dynamic>) {
      throw const BadResponseException();
    }

    final mealsData = data['meals'];

    if (mealsData is! List || mealsData.isEmpty) {
      throw const NotFoundException();
    }

    final mealData = mealsData.first;

    if (mealData is! Map<String, dynamic>) {
      throw const BadResponseException();
    }

    return Meal.fromJson(mealData);
  }
}
