import 'package:flutter/material.dart';
import 'package:application_menu/Data/dummy_data.dart';
import 'package:application_menu/Widgets/category_item.dart';
import 'package:application_menu/Models/meal.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({
    super.key,
    required this.toggleFavorite,
    required this.favoriteMeals,
  });

  final Function(Meal) toggleFavorite;
  final List<Meal> favoriteMeals;

  @override
  Widget build(BuildContext context) {
    return GridView(
      padding: EdgeInsets.all(20),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 20,
        childAspectRatio: 3 / 2,
      ),
      children: [
        for (final category in availableCategories)
          CategoryItem(
            category: category,
            toggleFavorite: toggleFavorite,
            favoriteMeals: favoriteMeals,
          ),
      ],
    );
  }
}