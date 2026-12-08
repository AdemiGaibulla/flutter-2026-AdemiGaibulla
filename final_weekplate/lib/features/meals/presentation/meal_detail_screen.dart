import 'package:flutter/material.dart';

import '../../../app/app_localizations.dart';
import '../model/meal.dart';
import '../state/meals_notifier.dart';

class MealDetailScreen extends StatefulWidget {
  final MealsNotifier notifier;
  final String mealId;

  const MealDetailScreen({
    super.key,
    required this.notifier,
    required this.mealId,
  });

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  late Future<Meal?> _mealFuture;

  @override
  void initState() {
    super.initState();
    _loadMeal();
  }

  void _loadMeal() {
    _mealFuture = widget.notifier.getMealById(widget.mealId);
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(texts.get('mealDetails'))),
      body: FutureBuilder<Meal?>(
        future: _mealFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError || snapshot.data == null) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(texts.get('couldNotLoadDetails')),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _loadMeal();
                      });
                    },
                    child: Text(texts.get('retry')),
                  ),
                ],
              ),
            );
          }

          return _buildMealDetails(snapshot.data!);
        },
      ),
    );
  }

  Widget _buildMealDetails(Meal meal) {
    final texts = AppLocalizations.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (meal.image.isNotEmpty)
            Image.network(
              meal.image,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const SizedBox(
                  height: 220,
                  child: Center(child: Icon(Icons.restaurant, size: 60)),
                );
              },
            ),
          const SizedBox(height: 20),
          Text(meal.name, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          Text('${texts.get('category')}: ${meal.category}'),
          Text('${texts.get('area')}: ${meal.area}'),
          const SizedBox(height: 24),
          Text(
            texts.get('ingredients'),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          for (final ingredient in meal.ingredients)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Expanded(child: Text(ingredient.name)),
                  Text(ingredient.measure),
                ],
              ),
            ),
          const SizedBox(height: 24),
          Text(
            texts.get('instructions'),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(meal.instructions),
        ],
      ),
    );
  }
}
