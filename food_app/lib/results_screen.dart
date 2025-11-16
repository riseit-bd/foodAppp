import 'dart:io';
import 'package:flutter/material.dart';
import 'package:food_app/food_data_service.dart';
import 'package:food_app/database_helper.dart';
import 'package:food_app/food_model.dart';
import 'package:share_plus/share_plus.dart';

class ResultsScreen extends StatefulWidget {
  final String? imagePath;
  final String? barcode;
  final String? foodName;
  final String apiKey;

  const ResultsScreen({super.key, this.imagePath, this.barcode, this.foodName, required this.apiKey});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  late Future<Map<String, dynamic>> _foodData;
  final dbHelper = DatabaseHelper.instance;

  @override
  void initState() {
    super.initState();
    if (widget.barcode != null) {
      _foodData = FoodDataService(apiKey: widget.apiKey).searchFoodByBarcode(widget.barcode!);
    } else if (widget.foodName != null) {
      _foodData = FoodDataService(apiKey: widget.apiKey).searchFood(widget.foodName!);
    } else {
      _foodData = FoodDataService(apiKey: widget.apiKey).searchFood('apple');
    }
  }

  void _saveFood(String foodName, double calories) {
    final food = Food(
      name: foodName,
      calories: calories,
      date: DateTime.now().toString(),
    );
    dbHelper.insert(food);
    Navigator.pop(context);
  }

  void _shareFood(String foodName, double calories) {
    Share.share('I just ate $foodName, which has $calories calories!');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Results'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            if (widget.imagePath != null) Image.file(File(widget.imagePath!)),
            const SizedBox(height: 20),
            FutureBuilder<Map<String, dynamic>>(
              future: _foodData,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  if (snapshot.data!['foods'].isEmpty) {
                    return const Text('No food found.');
                  }
                  final foodName = snapshot.data!['foods'][0]['description'];
                  final calories = snapshot.data!['foods'][0]['foodNutrients']
                      .firstWhere((nutrient) => nutrient['nutrientName'] == 'Energy')['value'];
                  return Column(
                    children: [
                      Text(foodName),
                      Text('Calories: $calories'),
                      ElevatedButton(
                        onPressed: () => _saveFood(foodName, calories.toDouble()),
                        child: const Text('Save'),
                      ),
                      ElevatedButton(
                        onPressed: () => _shareFood(foodName, calories.toDouble()),
                        child: const Text('Share'),
                      ),
                    ],
                  );
                } else if (snapshot.hasError) {
                  return Text('${snapshot.error}');
                }
                return const CircularProgressIndicator();
              },
            ),
          ],
        ),
      ),
    );
  }
}
