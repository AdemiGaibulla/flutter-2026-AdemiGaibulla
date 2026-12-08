import 'package:flutter/material.dart';

import '../../../app/app_localizations.dart';
import '../model/planned_meal.dart';
import '../state/week_plan_notifier.dart';
import '../../meals/state/meals_notifier.dart';
import 'add_edit_meal_screen.dart';

class WeekPlanScreen extends StatefulWidget {
  final WeekPlanNotifier notifier;
  final MealsNotifier mealsNotifier;

  const WeekPlanScreen({
    super.key,
    required this.notifier,
    required this.mealsNotifier,
  });

  @override
  State<WeekPlanScreen> createState() => _WeekPlanScreenState();
}

class _WeekPlanScreenState extends State<WeekPlanScreen> {
  @override
  void initState() {
    super.initState();
    widget.notifier.loadWeekPlan();
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(texts.get('weekPlan')),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return AddEditMealScreen(
                      mealsNotifier: widget.mealsNotifier,
                      weekPlanNotifier: widget.notifier,
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: widget.notifier,
        builder: (context, child) {
          if (widget.notifier.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (widget.notifier.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(widget.notifier.errorMessage!),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: widget.notifier.loadWeekPlan,
                    child: Text(texts.get('retry')),
                  ),
                ],
              ),
            );
          }

          if (widget.notifier.plans.isEmpty) {
            return Center(child: Text(texts.get('emptyPlan')));
          }

          return _buildPlanList(widget.notifier.plans);
        },
      ),
    );
  }


  Widget _buildPlanList(List<PlannedMeal> plans) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 600) {
          return GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 4,
            ),
            itemCount: plans.length,
            itemBuilder: (context, index) {
              return _buildPlanCard(plans[index]);
            },
          );
        }

        return ListView.builder(
          itemCount: plans.length,
          itemBuilder: (context, index) {
            return _buildPlanCard(plans[index]);
          },
        );
      },
    );
  }


  Widget _buildPlanCard(PlannedMeal plan) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        leading: _buildImage(plan.meal.image),
        title: Text(plan.meal.name),
        subtitle: Text(
          '${plan.date} • ${_getMealTypeLabel(plan.mealType)}',
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return AddEditMealScreen(
                        mealsNotifier: widget.mealsNotifier,
                        weekPlanNotifier: widget.notifier,
                        existingPlan: plan,
                      );
                    },
                  ),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                _confirmDelete(plan);
              },
            ),
          ],
        ),
      ),
    );
  }


  String _getMealTypeLabel(String mealType) {
    final texts = AppLocalizations.of(context);

    if (mealType == 'Breakfast') {
      return texts.get('breakfast');
    }

    if (mealType == 'Lunch') {
      return texts.get('lunch');
    }

    if (mealType == 'Dinner') {
      return texts.get('dinner');
    }

    return mealType;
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

  void _confirmDelete(PlannedMeal plan) {
    final texts = AppLocalizations.of(context);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(texts.get('confirmDelete')),
          content: Text('${texts.get('deleteMessage')}\n\n${plan.meal.name}'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text(texts.get('cancel')),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                widget.notifier.deleteMeal(plan.id);
              },
              child: Text(texts.get('delete')),
            ),
          ],
        );
      },
    );
  }
}
