import 'package:flutter/material.dart';
import 'models.dart';

class RandomMealPage extends StatelessWidget {
  final Meal morningMeal;
  final Meal afternoonMeal;
  final Meal nightMeal;

  const RandomMealPage({
    super.key,
    required this.morningMeal,
    required this.afternoonMeal,
    required this.nightMeal,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Daily Surprise Menu"),
        backgroundColor: Colors.lightGreen[700],
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _mealBox("Morning", morningMeal),
            _mealBox("Afternoon", afternoonMeal),
            _mealBox("Night", nightMeal),

            const SizedBox(height: 20),
            Text(
              "Total Calories: ${morningMeal.calories + afternoonMeal.calories + nightMeal.calories} kcal",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
    );
  }

  Widget _mealBox(String label, Meal meal) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      child: ListTile(
        title: Text("$label: ${meal.name}"),
        subtitle: Text("${meal.calories} kcal\n${meal.ingredients}"),
        leading: Image.network(meal.imageUrl, width: 70),
      ),
    );
  }
}
