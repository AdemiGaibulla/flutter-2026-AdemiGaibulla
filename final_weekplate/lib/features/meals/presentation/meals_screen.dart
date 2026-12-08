import 'package:flutter/material.dart';

import '../../../app/app_localizations.dart';
import '../model/meal.dart';
import '../state/meals_notifier.dart';
import 'meal_detail_screen.dart';

class MealsScreen extends StatefulWidget {
  final MealsNotifier notifier;

  const MealsScreen({super.key, required this.notifier});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final TextEditingController _searchController = TextEditingController();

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
    final texts = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(texts.get('appName'))),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              onChanged: _search,
              decoration: InputDecoration(
                labelText: texts.get('search'),
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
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
    final texts = AppLocalizations.of(context);

    if (widget.notifier.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (widget.notifier.errorMessage != null) {
      return _buildError();
    }

    if (widget.notifier.meals.isEmpty) {
      return Center(child: Text(texts.get('noMealsFound')));
    }

    return Column(
      children: [
        if (widget.notifier.isStale)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: Colors.orange.shade100,
            child: Text(
              texts.get('savedRecipes'),
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.black87),
            ),
          ),
        Expanded(child: _buildMealList(widget.notifier.meals)),
      ],
    );
  }

  Widget _buildError() {
    final texts = AppLocalizations.of(context);

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(widget.notifier.errorMessage ?? ''),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: widget.notifier.loadMeals,
            child: Text(texts.get('retry')),
          ),
        ],
      ),
    );
  }


  Widget _buildMealList(List<Meal> meals) {
    return RefreshIndicator(
      onRefresh: widget.notifier.loadMeals,
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 600) {
            return GridView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(10),
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 4,
              ),
              itemCount: meals.length,
              itemBuilder: (context, index) {
                return _buildMealCard(meals[index]);
              },
            );
          }

          return ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: meals.length,
            itemBuilder: (context, index) {
              return _buildMealCard(meals[index]);
            },
          );
        },
      ),
    );
  }

  Widget _buildMealCard(Meal meal) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        leading: _buildImage(meal.image),
        title: Text(meal.name),
        subtitle: Text('${meal.category} • ${meal.area}'),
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
      ),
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
