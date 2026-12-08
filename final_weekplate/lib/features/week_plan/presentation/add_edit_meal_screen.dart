import 'package:flutter/material.dart';

import '../../../app/app_localizations.dart';
import '../../meals/state/meals_notifier.dart';
import '../model/planned_meal.dart';
import '../state/week_plan_notifier.dart';

class AddEditMealScreen extends StatefulWidget {
  final MealsNotifier mealsNotifier;
  final WeekPlanNotifier weekPlanNotifier;
  final PlannedMeal? existingPlan;

  const AddEditMealScreen({
    super.key,
    required this.mealsNotifier,
    required this.weekPlanNotifier,
    this.existingPlan,
  });

  @override
  State<AddEditMealScreen> createState() => _AddEditMealScreenState();
}

class _AddEditMealScreenState extends State<AddEditMealScreen> {
  final _formKey = GlobalKey<FormState>();

  String? _selectedMealId;
  String _selectedMealType = 'Breakfast';
  late String _selectedDate;

  bool _isSaving = false;

  final List<String> _mealTypes = ['Breakfast', 'Lunch', 'Dinner'];

  bool get _isEditing => widget.existingPlan != null;

  @override
  void initState() {
    super.initState();

    if (widget.existingPlan != null) {
      _selectedMealId = widget.existingPlan!.meal.id;
      _selectedMealType = widget.existingPlan!.mealType;
      _selectedDate = widget.existingPlan!.date;
    } else {
      _selectedDate = _formatDate(DateTime.now());
    }

    if (widget.mealsNotifier.meals.isEmpty) {
      widget.mealsNotifier.loadMeals();
    }
  }

  String _formatDate(DateTime date) {
    String month = date.month.toString().padLeft(2, '0');
    String day = date.day.toString().padLeft(2, '0');

    return '${date.year}-$month-$day';
  }

  Future<void> _selectDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: DateTime.parse(_selectedDate),
      firstDate: DateTime(2026),
      lastDate: DateTime(2030),
    );

    if (selected != null) {
      setState(() {
        _selectedDate = _formatDate(selected);
      });
    }
  }

  Future<void> _save() async {
    final form = _formKey.currentState;

    if (form == null || !form.validate()) {
      return;
    }

    final mealId = _selectedMealId;

    if (mealId == null) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    widget.weekPlanNotifier.errorMessage = null;

    if (_isEditing) {
      await widget.weekPlanNotifier.updateMeal(
        id: widget.existingPlan!.id,
        mealId: mealId,
        date: _selectedDate,
        mealType: _selectedMealType,
      );
    } else {
      await widget.weekPlanNotifier.addMeal(
        mealId: mealId,
        date: _selectedDate,
        mealType: _selectedMealType,
      );
    }

    if (!mounted) return;

    setState(() {
      _isSaving = false;
    });

    if (widget.weekPlanNotifier.errorMessage == null) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? texts.get('editMeal') : texts.get('addMeal')),
      ),
      body: AnimatedBuilder(
        animation: widget.mealsNotifier,
        builder: (context, child) {
          if (widget.mealsNotifier.isLoading &&
              widget.mealsNotifier.meals.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (widget.mealsNotifier.meals.isEmpty) {
            return Center(child: Text(texts.get('noMealsAvailable')));
          }

          _selectedMealId ??= widget.mealsNotifier.meals.first.id;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: _selectedMealId,
                    decoration: InputDecoration(
                      labelText: texts.get('chooseMeal'),
                      border: const OutlineInputBorder(),
                    ),
                    items: widget.mealsNotifier.meals.map((meal) {
                      return DropdownMenuItem(
                        value: meal.id,
                        child: Text(meal.name),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedMealId = value;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return texts.get('pleaseChooseMeal');
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  Text(
                    texts.get('date'),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),

                  const SizedBox(height: 8),

                  OutlinedButton.icon(
                    onPressed: _selectDate,
                    icon: const Icon(Icons.calendar_today),
                    label: Text(_selectedDate),
                  ),

                  const SizedBox(height: 20),

                  DropdownButtonFormField<String>(
                    initialValue: _selectedMealType,
                    decoration: InputDecoration(
                      labelText: texts.get('mealType'),
                      border: const OutlineInputBorder(),
                    ),
                    items: _mealTypes.map((type) {
                      String label = type;

                      if (type == 'Breakfast') {
                        label = texts.get('breakfast');
                      } else if (type == 'Lunch') {
                        label = texts.get('lunch');
                      } else if (type == 'Dinner') {
                        label = texts.get('dinner');
                      }

                      return DropdownMenuItem(value: type, child: Text(label));
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _selectedMealType = value;
                        });
                      }
                    },
                  ),

                  const SizedBox(height: 24),

                  if (widget.weekPlanNotifier.errorMessage != null)
                    Text(
                      widget.weekPlanNotifier.errorMessage!,
                      style: const TextStyle(color: Colors.red),
                    ),

                  ElevatedButton(
                    onPressed: _isSaving ? null : _save,
                    child: _isSaving
                        ? const CircularProgressIndicator()
                        : Text(
                            _isEditing
                                ? texts.get('saveChanges')
                                : texts.get('addToPlan'),
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
