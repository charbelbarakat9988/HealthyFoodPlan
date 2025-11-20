class Meal {
  final String name;
  final int calories;
  final String ingredients;
  final String imageUrl;

  Meal({
    required this.name,
    required this.calories,
    required this.ingredients,
    required this.imageUrl,
  });
}

final Map<String, List<Meal>> mealData = {
  "morning": [
    Meal(
      name: "Oatmeal",
      calories: 350,
      ingredients: "Oats, Banana, Honey, Almonds",
      imageUrl: "assets/oatmeal.webp",
    ),
    Meal(
      name: "Greek Yogurt",
      calories: 300,
      ingredients: "Greek Yogurt, Berries, Granola",
      imageUrl: "assets/greek.jpeg",
    ),
    Meal(
      name: "Avocado Toast",
      calories: 280,
      ingredients: "Whole-wheat bread, Avocado, Egg, Chili flakes",
      imageUrl: "assets/Avocado Toast.jpeg",
    ),
    Meal(
      name: "Smoothie Bowl",
      calories: 320,
      ingredients: "Berries, Spinach, Protein powder, Milk",
      imageUrl: "assets/Smoothie Bowl.jpeg",
    ),
    Meal(
      name: "Scrambled Eggs",
      calories: 380,
      ingredients: "Eggs, Feta cheese, Bell peppers",
      imageUrl: "assets/Scrambled Eggs.jpeg",
    ),
    Meal(
      name: "Cottage Cheese Pancakes",
      calories: 310,
      ingredients: "Cottage cheese, Flour, Maple syrup",
      imageUrl: "assets/Cottage Cheese Pancakes.jpeg",
    ),
    Meal(
      name: "Chia Seed Pudding",
      calories: 290,
      ingredients: "Chia seeds, Coconut milk, Mango",
      imageUrl: "assets/Chia Seed Pudding.jpeg",
    ),
  ],

  "afternoon": [
    Meal(
      name: "Chicken Salad",
      calories: 450,
      ingredients: "Chicken, Lettuce, Olive Oil",
      imageUrl: "assets/Chicken Salad.jpeg",
    ),
    Meal(
      name: "Quinoa Bowl",
      calories: 480,
      ingredients: "Quinoa, Black beans, Corn, Salsa",
      imageUrl: "assets/Quinoa Bowl.jpeg",
    ),
    Meal(
      name: "Lentil Soup",
      calories: 350,
      ingredients: "Lentils, Celery, Carrots, Broth",
      imageUrl: "assets/Lentil Soup.jpeg",
    ),
    Meal(
      name: "Turkey Wrap",
      calories: 420,
      ingredients: "Whole-wheat tortilla, Turkey breast, Hummus, Tomato",
      imageUrl: "assets/Turkey Wrap.jpg",
    ),
    Meal(
      name: "Buddha Bowl",
      calories: 500,
      ingredients: "Brown rice, Tofu, Broccoli, Peanut sauce",
      imageUrl: "assets/Buddha Bowl.jpeg",
    ),
    Meal(
      name: "Tuna Sandwich",
      calories: 390,
      ingredients: "Whole-wheat bread, Canned tuna, Light mayo, Cucumber",
      imageUrl: "assets/Tuna Sandwich.jpeg",
    ),
    Meal(
      name: "Vegetable Stir-fry",
      calories: 410,
      ingredients: "Mixed vegetables, Soy sauce, Brown rice",
      imageUrl: "assets/Vegetable Stir-Fry.jpeg",
    ),
  ],

  "night": [
    Meal(
      name: "Veg Soup",
      calories: 220,
      ingredients: "Carrots, Potato, Zucchini",
      imageUrl: "assets/Veg Soup.jpeg",
    ),
    Meal(
      name: "Salmon + Veggies",
      calories: 400,
      ingredients: "Salmon fillet, Broccoli, Lemon",
      imageUrl: "assets/Salmon + Veggies.jpeg",
    ),
    Meal(
      name: "Grilled Steak & Asparagus",
      calories: 550,
      ingredients: "Lean steak, Asparagus, Garlic butter",
      imageUrl: "assets/Grilled Steak & Asparagus.jpeg",
    ),
    Meal(
      name: "Chicken & Sweet Potato",
      calories: 470,
      ingredients: "Chicken breast, Sweet potato, Green beans",
      imageUrl: "assets/Chicken & Sweet Potato.jpeg",
    ),
    Meal(
      name: "Shrimp Scampi",
      calories: 430,
      ingredients: "Shrimp, Zucchini noodles, Lemon, Garlic",
      imageUrl: "assets/Shrimp Scampi.jpeg",
    ),
    Meal(
      name: "Tofu Curry",
      calories: 460,
      ingredients: "Tofu, Coconut milk, Curry paste, Cauliflower",
      imageUrl: "assets/Tofu Curry.jpeg",
    ),
    Meal(
      name: "Black Bean Burgers",
      calories: 400,
      ingredients: "Black beans, Bun, Lettuce, Salsa",
      imageUrl: "assets/Black Bean Burgers.jpeg",
    ),
  ],
};
