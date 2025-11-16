import 'package:flutter/material.dart';
import 'package:food_app/database_helper.dart';
import 'package:food_app/food_model.dart';
import 'package:intl/intl.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final dbHelper = DatabaseHelper.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
      ),
      body: FutureBuilder<List<Food>>(
        future: dbHelper.queryAllFoods(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final foodsByDate = <String, List<Food>>{};
          for (final food in snapshot.data!) {
            final date = DateFormat.yMMMMd().format(DateTime.parse(food.date));
            if (foodsByDate[date] == null) {
              foodsByDate[date] = [];
            }
            foodsByDate[date]!.add(food);
          }

          return ListView.builder(
            itemCount: foodsByDate.length,
            itemBuilder: (context, index) {
              final date = foodsByDate.keys.elementAt(index);
              final foods = foodsByDate[date]!;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      date,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  ...foods.map((food) => ListTile(
                        title: Text(food.name),
                        subtitle: Text('Calories: ${food.calories}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            setState(() {
                              dbHelper.delete(food.id!);
                            });
                          },
                        ),
                      )),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
