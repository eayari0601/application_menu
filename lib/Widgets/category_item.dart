import 'package:application_menu/Models/meal.dart';
import 'package:flutter/material.dart';
import 'package:application_menu/Data/dummy_data.dart';
import 'package:application_menu/Models/category.dart';
import 'package:application_menu/Screens/meal_screen.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    required this.category,
    super.key,
  });

  final Category category;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        final List<Meal> meals = dummyMeals
            .where((element) => element.categories.contains(category.id))
            .toList();

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MealsScreen(meals: meals),
          ),
        );
      },
      borderRadius: BorderRadius.circular(11),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [category.color, category.color.withAlpha(155)],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
          borderRadius: BorderRadius.circular(11),
        ),
        child: Text(
          category.title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}