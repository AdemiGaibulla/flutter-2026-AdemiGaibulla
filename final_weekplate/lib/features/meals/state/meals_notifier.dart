import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/errors/api_exception.dart';
import '../data/meal_repository.dart';
import '../model/meal.dart';

class MealsNotifier extends ChangeNotifier {
  final MealRepository _repository;

  MealsNotifier(this._repository);

  List<Meal> meals = [];

  bool isLoading = false;
  String? errorMessage;

  Timer? _debounce;

  bool isStale = false;

  Future<void> loadMeals() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      meals = await _repository.getMeals('');
      isStale = _repository.isStale;
    } on ApiException {
      errorMessage = 'Could not load meals';
    } catch (e) {
      errorMessage = 'Something went wrong';
    }

    isLoading = false;
    notifyListeners();
  }

  void searchMeals(String query) {
    _debounce?.cancel();

    _debounce = Timer(const Duration(milliseconds: 400), () async {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      try {
        meals = await _repository.getMeals(query);
        isStale = _repository.isStale;
      } on ApiException {
        errorMessage = 'Could not search meals';
      } catch (e) {
        errorMessage = 'Something went wrong';
      }

      isLoading = false;
      notifyListeners();
    });
  }

  Future<Meal?> getMealById(String id) async {
    try {
      return await _repository.getMealById(id);
    } on ApiException {
      errorMessage = 'Could not load meal details';
      notifyListeners();
      return null;
    } catch (e) {
      errorMessage = 'Something went wrong';
      notifyListeners();
      return null;
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
