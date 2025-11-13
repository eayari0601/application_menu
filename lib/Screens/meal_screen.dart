import 'package:flutter/material.dart';
import 'package:application_menu/Models/meal.dart';
import 'package:application_menu/Widgets/meal_item.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({
    required this.meals,
    required this.toggleFavorite,
    required this.favoriteMeals,
    super.key,
  });

  final List<Meal> meals;
  final Function(Meal) toggleFavorite;
  final List<Meal> favoriteMeals;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Meals')),
      body: meals.isEmpty
          ? Center(
              child: Text(
                'No meals found!',
                style: TextStyle(fontSize: 18),
              ),
            )
          : SingleChildScrollView(
              child: Column(
                children: meals
                    .map((element) => MealItem(
                          meal: element,
                          toggleFavorite: toggleFavorite,
                          favoriteMeals: favoriteMeals,
                        ))
                    .toList(),
              ),
            ),
    );
  }
}