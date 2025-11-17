import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:application_menu/Screens/tab_screen.dart';
import 'package:application_menu/service/MealProvider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MealProvider(),
      child: MaterialApp(
        title: 'Menu App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          fontFamily: 'Raleway',
        ),
        home: const TabScreen(),
      ),
    );
  }
}