import '../../../core/errors/api_exception.dart';
import '../model/meal.dart';
import 'meal_repository.dart';

class FakeMealRepository implements MealRepository {
  final List<Meal> _meals = [
    Meal(
      id: '1',
      name: 'Chicken Teriyaki',
      image: '',
      category: 'Chicken',
      area: 'Japanese',
      instructions: 'Cook the chicken with teriyaki sauce.',
      ingredients: [
        Ingredient(name: 'Chicken', measure: '500g'),
        Ingredient(name: 'Soy sauce', measure: '2 tbsp'),
      ],
    ),
    Meal(
      id: '2',
      name: 'Beef and Mustard Pie',
      image: '',
      category: 'Beef',
      area: 'British',
      instructions: 'Prepare beef and bake it in pastry.',
      ingredients: [
        Ingredient(name: 'Beef', measure: '500g'),
        Ingredient(name: 'Mustard', measure: '1 tbsp'),
      ],
    ),
    Meal(
      id: '3',
      name: 'Pasta Carbonara',
      image: '',
      category: 'Pasta',
      area: 'Italian',
      instructions: 'Cook pasta and mix with the sauce.',
      ingredients: [
        Ingredient(name: 'Pasta', measure: '200g'),
        Ingredient(name: 'Eggs', measure: '2'),
        Ingredient(name: 'Parmesan', measure: '50g'),
      ],
    ),
  ];

  @override
  bool get isStale => false;

  @override
  Future<List<Meal>> getMeals(String search) async {
    if (search.isEmpty) {
      return _meals;
    }

    List<Meal> results = [];

    for (final meal in _meals) {
      if (meal.name.toLowerCase().contains(search.toLowerCase())) {
        results.add(meal);
      }
    }

    return results;
  }

  @override
  Future<Meal> getMealById(String id) async {
    for (final meal in _meals) {
      if (meal.id == id) {
        return meal;
      }
    }

    throw const NotFoundException();
  }
}
