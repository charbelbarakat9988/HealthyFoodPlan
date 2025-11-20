import 'dart:math';
import 'package:flutter/material.dart';
import 'meal_page.dart';
import 'models.dart';
import 'random_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Map<String, Meal> _selectRandomMeals() {
    final Random random = Random();
    final Map<String, Meal> selectedMeals = {};

    for (var time in mealData.keys) {
      final meals = mealData[time]!;
      selectedMeals[time] = meals[random.nextInt(meals.length)];
    }

    return selectedMeals;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,

      appBar: AppBar(
        title: const Text(
          "Don't stress over the menu. Just pick your meal time!"
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
      ),

      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/foodbackground.jpg',
              fit: BoxFit.cover,
            ),
          ),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                timeButton(context, "Morning"),
                timeButton(context, "Afternoon"),
                timeButton(context, "Night"),
                _randomMealButton(context),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget timeButton(BuildContext ctx, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white70,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(label, style: const TextStyle(fontSize: 20)),
        onPressed: () {
          Navigator.push(
            ctx,
            MaterialPageRoute(
              builder: (_) => MealPage(time: label.toLowerCase()),
            ),
          );
        },
      ),
    );
  }

  Widget _randomMealButton(BuildContext ctx) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
      child: ElevatedButton.icon(
        icon: const Icon(Icons.shuffle, color: Colors.white),
        label: const Text(
          "Surprise Me! (Random Plan)",
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.lightGreen[700],
          padding: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),

        onPressed: () {
          final selected = _selectRandomMeals();

          Navigator.push(
            ctx,
            MaterialPageRoute(
              builder: (_) => RandomMealPage(
                morningMeal: selected["morning"]!,
                afternoonMeal: selected["afternoon"]!,
                nightMeal: selected["night"]!,
              ),
            ),
          );
        },
      ),
    );
  }
}
