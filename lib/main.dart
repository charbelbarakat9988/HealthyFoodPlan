import 'package:flutter/material.dart';
import 'home_page.dart';

void main() {
  runApp(const MealTimeApp());
}

class MealTimeApp extends StatelessWidget {
  const MealTimeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Meal Planner",
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}
