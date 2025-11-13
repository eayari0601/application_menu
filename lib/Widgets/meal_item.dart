import 'package:flutter/material.dart';
import 'package:application_menu/Models/meal.dart';
import 'package:application_menu/Screens/meal_detail_screen.dart';

class MealItem extends StatelessWidget {
  const MealItem({
    super.key,
    required this.meal,
    required this.toggleFavorite,
    required this.favoriteMeals,
  });

  final Meal meal;
  final Function(Meal) toggleFavorite;
  final List<Meal> favoriteMeals;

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

  @override
  Widget build(BuildContext context) {
    bool isFavorite = favoriteMeals.contains(meal);

    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (ctx) => MealDetailScreen(
              meal: meal,
              toggleFavorite: toggleFavorite,
              favoriteMeals: favoriteMeals,
            ),
          ),
        );
      },
      child: Card(
        elevation: 2,
        clipBehavior: Clip.hardEdge,
        margin: EdgeInsets.all(8),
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
                decoration: BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: Icon(
                    isFavorite ? Icons.star : Icons.star_border,
                    color: Colors.yellow,
                    size: 24,
                  ),
                  onPressed: () => toggleFavorite(meal),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: EdgeInsets.all(8),
                color: Colors.black.withAlpha(180),
                child: Column(
                  children: [
                    Text(
                      meal.title,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.alarm_sharp, color: Colors.white),
                            SizedBox(width: 8),
                            Text(
                              "${meal.duration}m",
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.settings_applications_outlined,
                                color: Colors.white),
                            SizedBox(width: 8),
                            Text(
                              "${meal.steps.length}",
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.ac_unit, color: Colors.white),
                            SizedBox(width: 8),
                            Text(
                              _getComplexity(),
                              style: TextStyle(color: Colors.white),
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