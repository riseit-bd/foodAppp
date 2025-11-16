import 'package:flutter/material.dart';

class MealPlanScreen extends StatelessWidget {
  const MealPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weekly Meal Plan'),
      ),
      body: ListView(
        children: const [
          ListTile(
            title: Text('Monday'),
            subtitle: Text('Breakfast: Oatmeal, Lunch: Salad, Dinner: Chicken and Rice'),
          ),
          ListTile(
            title: Text('Tuesday'),
            subtitle: Text('Breakfast: Eggs, Lunch: Sandwich, Dinner: Pasta'),
          ),
          ListTile(
            title: Text('Wednesday'),
            subtitle: Text('Breakfast: Yogurt, Lunch: Soup, Dinner: Fish and Vegetables'),
          ),
          ListTile(
            title: Text('Thursday'),
            subtitle: Text('Breakfast: Smoothie, Lunch: Leftovers, Dinner: Tacos'),
          ),
          ListTile(
            title: Text('Friday'),
            subtitle: Text('Breakfast: Cereal, Lunch: Pizza, Dinner: Steak and Potatoes'),
          ),
          ListTile(
            title: Text('Saturday'),
            subtitle: Text('Breakfast: Pancakes, Lunch: Burgers, Dinner: Sushi'),
          ),
          ListTile(
            title: Text('Sunday'),
            subtitle: Text('Breakfast: Waffles, Lunch: Roast Chicken, Dinner: Soup and Sandwiches'),
          ),
        ],
      ),
    );
  }
}
