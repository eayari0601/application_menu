import 'package:flutter/material.dart';
import 'package:application_menu/Models/meal.dart';

class MealDetailScreen extends StatelessWidget {
  const MealDetailScreen({
    super.key,
    required this.meal,
    required this.toggleFavorite,
    required this.favoriteMeals,
  });

  final Meal meal;
  final Function(Meal) toggleFavorite;
  final List<Meal> favoriteMeals;

  @override
  Widget build(BuildContext context) {
    bool isFavorite = favoriteMeals.contains(meal);

    return Scaffold(
      appBar: AppBar(
        title: Text(meal.title),
        actions: [
          IconButton(
            onPressed: () => toggleFavorite(meal),
            icon: Icon(
              isFavorite ? Icons.star : Icons.star_border,
              color: Colors.yellow,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(meal.imageUrl),
            
            Text(
              meal.title,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            
            Text(
              "Ingredients",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            
            for (final ingredient in meal.ingredients) Text(ingredient),
            SizedBox(height: 10),

            Text(
              "Steps",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            
            for (final step in meal.steps)
              Text(step, textAlign: TextAlign.start),
          ],
        ),
      ),
    );
  }
}