import 'package:flutter/material.dart';
import 'package:application_menu/Screens/categories_screen.dart';
import 'package:application_menu/Screens/faviorites_screen.dart';
import 'package:application_menu/service/MealProvider.dart';

class TabScreen extends StatefulWidget {
  const TabScreen({super.key});

  @override
  State<TabScreen> createState() => _TabScreenState();
}

class _TabScreenState extends State<TabScreen> {
  int _selectedIndex = 0;

  final List<Map<String, Object>> _pages = [
    {
      'title': 'Categories',
      'page': const CategoriesScreen(),
    },
    {
      'title': 'Favorites',
      'page': const FavoritesScreen(),
    },
  ];

  void _onChangePage(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_pages[_selectedIndex]['title'] as String),
      ),
      body: _pages[_selectedIndex]['page'] as Widget,
      bottomNavigationBar: BottomNavigationBar(
        onTap: _onChangePage,
        currentIndex: _selectedIndex,
        items: const [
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