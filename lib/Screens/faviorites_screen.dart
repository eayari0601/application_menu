import 'package:application_menu/service/MealProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:application_menu/Models/meal.dart';
import 'package:application_menu/Widgets/meal_item.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MealProvider>(
      builder: (context, mealsServices, child) {
        final favoriteMeals = mealsServices.mealsFavorites;

        return Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Total Favorites: ${favoriteMeals.length}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: favoriteMeals.isEmpty
                  ? const Center(
                      child: Text(
                        'No favorites yet!',
                        style: TextStyle(fontSize: 18),
                      ),
                    )
                  : SingleChildScrollView(
                      child: Column(
                        children: favoriteMeals
                            .map(
                              (meal) => MealItem(meal: meal),
                            )
                            .toList(),
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }
}