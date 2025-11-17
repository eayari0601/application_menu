import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:application_menu/Models/meal.dart';
import 'package:application_menu/Screens/meal_detail_screen.dart';
import 'package:application_menu/service/MealProvider.dart';

class MealItem extends StatelessWidget {
  const MealItem({
    super.key,
    required this.meal,
  });

  final Meal meal;

  String _getComplexity() {
    switch (meal.complexity) {
      case Complexity.simple:
        return "Simple";
      case Complexity.challenging:
        return "Challenging";
      case Complexity.hard:
        return "Hard";
    }
  }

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
    final mealsServices = Provider.of<MealProvider>(context);
    final isFavorite = mealsServices.isFavorite(meal);

    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (ctx) => MealDetailScreen(meal: meal),
          ),
        );
      },
      child: Card(
        elevation: 2,
        clipBehavior: Clip.hardEdge,
        margin: const EdgeInsets.all(8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Stack(
          children: [
            Image.network(
              meal.imageUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Positioned(
              top: 10,
              right: 10,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: Icon(
                    isFavorite ? Icons.star : Icons.star_border,
                    color: Colors.yellow,
                    size: 24,
                  ),
                  onPressed: () {
                    mealsServices.toggleFavorite(meal);
                    _showSnackBarWithUndo(context, !isFavorite);
                  },
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(8),
                color: Colors.black.withAlpha(180),
                child: Column(
                  children: [
                    Text(
                      meal.title,
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.alarm_sharp, color: Colors.white),
                            const SizedBox(width: 8),
                            Text(
                              "${meal.duration}m",
                              style: const TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            const Icon(Icons.settings_applications_outlined,
                                color: Colors.white),
                            const SizedBox(width: 8),
                            Text(
                              "${meal.steps.length}",
                              style: const TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            const Icon(Icons.ac_unit, color: Colors.white),
                            const SizedBox(width: 8),
                            Text(
                              _getComplexity(),
                              style: const TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}