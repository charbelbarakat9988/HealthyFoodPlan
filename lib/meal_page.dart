import 'package:flutter/material.dart';
import 'models.dart';

class MealPage extends StatelessWidget {
  final String time;

  const MealPage({super.key, required this.time});

  @override
  Widget build(BuildContext context) {
    final titleTime = time[0].toUpperCase() + time.substring(1);
    final meals = mealData[time] ?? mealData["night"]!;

    return Scaffold(
      appBar: AppBar(
        title: Text("Meals for $titleTime"),
        backgroundColor: Colors.lightGreen[700],
        foregroundColor: Colors.white,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: meals.length,
        itemBuilder: (context, index) {
          return _mealCard(meals[index]);
        },
      ),
    );
  }

  Widget _mealCard(Meal meal) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: Image.network(meal.imageUrl, width: 70, fit: BoxFit.cover),
        title: Text(meal.name),
        subtitle: Text("${meal.calories} kcal\n${meal.ingredients}"),
      ),
    );
  }
}
