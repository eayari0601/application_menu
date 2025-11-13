import 'package:flutter/material.dart';
import 'package:application_menu/Models/meal.dart';
import 'package:application_menu/Widgets/meal_item.dart';

class FavioritesScreen extends StatelessWidget {
  const FavioritesScreen({
    super.key,
    required this.meals,
    required this.toggleFavorite,
    required this.favoriteMeals,
  });

  final List<Meal> meals;
  final Function(Meal) toggleFavorite;
  final List<Meal> favoriteMeals;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(16),
          child: Text(
            'Total Favorites: ${meals.length}',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: meals.isEmpty
              ? Center(
                  child: Text(
                    'No favorites yet!',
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
        ),
      ],
    );
  }
}