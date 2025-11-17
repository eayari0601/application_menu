import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:application_menu/Models/meal.dart';
import 'package:application_menu/service/MealProvider.dart';

class MealDetailScreen extends StatelessWidget {
  const MealDetailScreen({
    super.key,
    required this.meal,
  });

  final Meal meal;

  void _showSnackBarWithUndo(BuildContext context, bool wasAdded) {
    final mealsServices = Provider.of<MealProvider>(context, listen: false);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          wasAdded 
            ? '${meal.title} ajouté aux favoris!' 
            : '${meal.title} retiré des favoris!',
        ),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'ANNULER',
          textColor: Colors.yellow,
          onPressed: () {
            mealsServices.undoLastAction();
          },
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Récupération du service
    final mealsServices = Provider.of<MealProvider>(context);
    final isFavorite = mealsServices.isFavorite(meal);

    return Scaffold(
      appBar: AppBar(
        title: Text(meal.title),
        actions: [
          IconButton(
            onPressed: () {
              mealsServices.toggleFavorite(meal);
              _showSnackBarWithUndo(context, !isFavorite);
            },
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
            const SizedBox(height: 15),

            Text(
              meal.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            const Text(
              "Ingredients",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Liste des ingrédients
            for (final ingredient in meal.ingredients)
              Text(
                ingredient,
                style: const TextStyle(fontSize: 16),
              ),
            const SizedBox(height: 20),

            const Text(
              "Steps",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Liste des étapes
            for (final step in meal.steps)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                child: Text(
                  "• $step",
                  textAlign: TextAlign.start,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
          ],
        ),
      ),
    );
  }
}