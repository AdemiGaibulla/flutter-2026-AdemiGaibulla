import 'package:flutter/material.dart';

import '../model/meal.dart';
import '../state/meals_notifier.dart';
import 'meal_detail_screen.dart';

class MealsScreen extends StatefulWidget {
  final MealsNotifier notifier;

  const MealsScreen({
    super.key,
    required this.notifier,
  });

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final TextEditingController _searchController =
  TextEditingController();

  @override
  void initState() {
    super.initState();
    widget.notifier.loadMeals();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _search(String value) {
    widget.notifier.searchMeals(value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WeekPlate'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              onChanged: _search,
              decoration: const InputDecoration(
                labelText: 'Search meals',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: AnimatedBuilder(
              animation: widget.notifier,
              builder: (context, child) {
                return _buildContent();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (widget.notifier.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (widget.notifier.errorMessage != null) {
      return _buildError();
    }

    if (widget.notifier.meals.isEmpty) {
      return const Center(
        child: Text('No meals found'),
      );
    }

    return _buildMealList(widget.notifier.meals);
  }

  Widget _buildError() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(widget.notifier.errorMessage ?? ''),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: widget.notifier.loadMeals,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildMealList(List<Meal> meals) {
    return ListView.builder(
      itemCount: meals.length,
      itemBuilder: (context, index) {
        final meal = meals[index];

        return Card(
          margin: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 6,
          ),
          child: ListTile(
            leading: _buildImage(meal.image),
            title: Text(meal.name),
            subtitle: Text(
              '${meal.category} • ${meal.area}',
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return MealDetailScreen(
                      notifier: widget.notifier,
                      mealId: meal.id,
                    );
                  },
                ),
              );
            },
          )
        );
      },
    );
  }

  Widget _buildImage(String image) {
    if (image.isEmpty) {
      return const SizedBox(
        width: 60,
        height: 60,
        child: Icon(Icons.restaurant),
      );
    }

    return Image.network(
      image,
      width: 60,
      height: 60,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return const SizedBox(
          width: 60,
          height: 60,
          child: Icon(Icons.restaurant),
        );
      },
    );
  }
}
