import 'package:flutter/material.dart';

import '../../../core/errors/api_exception.dart';
import '../data/week_plan_repository.dart';
import '../model/planned_meal.dart';

class WeekPlanNotifier extends ChangeNotifier {
  final WeekPlanRepository _repository;

  WeekPlanNotifier(this._repository);

  List<PlannedMeal> plans = [];

  bool isLoading = false;
  String? errorMessage;

  Future<void> loadWeekPlan() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      plans = await _repository.getWeekPlan();
    } on ApiException {
      errorMessage = 'Could not load week plan';
    } catch (e) {
      errorMessage = 'Something went wrong';
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> addMeal({
    required String mealId,
    required String date,
    required String mealType,
  }) async {
    try {
      await _repository.addMeal(
        mealId: mealId,
        date: date,
        mealType: mealType,
      );

      await loadWeekPlan();
    } catch (e) {
      errorMessage = 'Could not add meal';
      notifyListeners();
    }
  }

  Future<void> updateMeal({
    required String id,
    required String mealId,
    required String date,
    required String mealType,
  }) async {
    try {
      await _repository.updateMeal(
        id: id,
        mealId: mealId,
        date: date,
        mealType: mealType,
      );

      await loadWeekPlan();
    } catch (e) {
      errorMessage = 'Could not update meal';
      notifyListeners();
    }
  }

  Future<void> deleteMeal(String id) async {
    try {
      await _repository.deleteMeal(id);
      await loadWeekPlan();
    } catch (e) {
      errorMessage = 'Could not delete meal';
      notifyListeners();
    }
  }
}