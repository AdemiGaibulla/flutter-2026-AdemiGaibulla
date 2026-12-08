import 'package:flutter/material.dart';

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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Week Plan'),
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
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (widget.notifier.plans.isEmpty) {
            return const Center(child: Text('Your week plan is empty'));
          }

          return _buildPlanList(widget.notifier.plans);
        },
      ),
    );
  }

  Widget _buildPlanList(List<PlannedMeal> plans) {
    return ListView.builder(
      itemCount: plans.length,
      itemBuilder: (context, index) {
        final plan = plans[index];

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: ListTile(
            leading: _buildImage(plan.meal.image),
            title: Text(plan.meal.name),
            subtitle: Text('${plan.date} • ${plan.mealType}'),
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

  void _confirmDelete(PlannedMeal plan) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Remove meal?'),
          content: Text('Remove ${plan.meal.name} from your week plan?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                widget.notifier.deleteMeal(plan.id);
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }
}
