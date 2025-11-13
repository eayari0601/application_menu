import 'package:flutter/material.dart';
import 'package:application_menu/Screens/categories_screen.dart';
import 'package:application_menu/Screens/faviorites_screen.dart';
import 'package:application_menu/Models/meal.dart';

class TabScreen extends StatefulWidget {
  const TabScreen({super.key});

  @override
  State<TabScreen> createState() => _TabScreenState();
}

class _TabScreenState extends State<TabScreen> {
  String _pageTitle = 'Categories';
  Widget _currentPage = CategoriesScreen(
    toggleFavorite: (Meal meal) {},
    favoriteMeals: [],
  );
  List<Meal> _favoriteMeals = [];

  void _onchangePage(int index) {
    if (index == 0) {
      setState(() {
        _pageTitle = 'Categories';
        _currentPage = CategoriesScreen(
          toggleFavorite: _toggleFavorite,
          favoriteMeals: _favoriteMeals,
        );
      });
    } else {
      setState(() {
        _pageTitle = 'Favorites';
        _currentPage = FavioritesScreen(
          meals: _favoriteMeals,
          toggleFavorite: _toggleFavorite,
          favoriteMeals: _favoriteMeals,
        );
      });
    }
  }

  void _toggleFavorite(Meal meal) {
    setState(() {
      if (_favoriteMeals.contains(meal)) {
        _favoriteMeals.remove(meal);
      } else {
        _favoriteMeals.add(meal);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _currentPage = CategoriesScreen(
      toggleFavorite: _toggleFavorite,
      favoriteMeals: _favoriteMeals,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_pageTitle)),
      body: _currentPage,
      bottomNavigationBar: BottomNavigationBar(
        onTap: _onchangePage,
        currentIndex: 0,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}