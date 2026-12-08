import 'dart:convert';

import '../../../core/api/api_client.dart';
import '../../../core/errors/api_exception.dart';
import '../../../core/storage/file_cache.dart';
import '../model/meal.dart';
import 'meal_repository.dart';

class ApiMealRepository implements MealRepository {
  final ApiClient _client;
  final FileCache _fileCache;

  ApiMealRepository(this._client, this._fileCache);

  @override
  bool isStale = false;

  @override
  Future<List<Meal>> getMeals(String search) async {
    String query = search;

    if (query.isEmpty) {
      query = 'a';
    }

    final cacheName = 'meals_${Uri.encodeComponent(search.toLowerCase())}';

    dynamic data;

    try {
      data = await _client.get(
        '/search.php?s=${Uri.encodeQueryComponent(query)}',
      );

      await _fileCache.save(cacheName, jsonEncode(data));

      isStale = false;
    } on NoConnectionException {
      final cachedData = await _fileCache.read(cacheName);

      if (cachedData == null) {
        rethrow;
      }

      data = jsonDecode(cachedData);
      isStale = true;
    }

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
