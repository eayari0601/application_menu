import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:application_menu/Models/meal.dart';
import 'package:application_menu/Widgets/meal_item.dart';
import 'package:application_menu/service/MealProvider.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({
    required this.meals,
    super.key,
  });

  final List<Meal> meals;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Meals')),
      body: meals.isEmpty
          ? const Center(
              child: Text(
                'No meals found!',
                style: TextStyle(fontSize: 18),
              ),
            )
          : SingleChildScrollView(
              child: Column(
                children: meals
                    .map((meal) => MealItem(meal: meal))
                    .toList(),
              ),
            ),
    );
  }
}