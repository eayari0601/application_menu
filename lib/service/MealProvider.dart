import 'package:flutter/material.dart';
import 'package:application_menu/Models/meal.dart';

class MealProvider extends ChangeNotifier {
  final List<Meal> mealsFavorites = [];
  
  Meal? _lastToggledMeal;
  bool? _wasAdded;

  void toggleFavorite(Meal meal) {
    final isExisting = mealsFavorites.contains(meal);

    if (isExisting) {
      mealsFavorites.remove(meal);
      _lastToggledMeal = meal;
      _wasAdded = false;
    } else {
      mealsFavorites.add(meal);
      _lastToggledMeal = meal;
      _wasAdded = true;
    }

    notifyListeners();
  }

  void undoLastAction() {
    if (_lastToggledMeal != null && _wasAdded != null) {
      if (_wasAdded!) {
        mealsFavorites.remove(_lastToggledMeal);
      } else {
        mealsFavorites.add(_lastToggledMeal!);
      }
      _lastToggledMeal = null;
      _wasAdded = null;
      notifyListeners();
    }
  }

  bool get canUndo => _lastToggledMeal != null;

  bool isFavorite(Meal meal) {
    return mealsFavorites.contains(meal);
  }
}