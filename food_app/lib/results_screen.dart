import 'dart:io';
import 'package:flutter/material.dart';
import 'package:food_app/food_data_service.dart';

class ResultsScreen extends StatefulWidget {
  final String imagePath;
  final String apiKey;

  const ResultsScreen({super.key, required this.imagePath, required this.apiKey});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  late Future<Map<String, dynamic>> _foodData;

  @override
  void initState() {
    super.initState();
    _foodData = FoodDataService(apiKey: widget.apiKey).searchFood('apple');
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
            Image.file(File(widget.imagePath)),
            const SizedBox(height: 20),
            FutureBuilder<Map<String, dynamic>>(
              future: _foodData,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return Text(snapshot.data.toString());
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
