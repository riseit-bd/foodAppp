import 'dart:convert';
import 'package:http/http.dart' as http;

class FoodDataService {
  final String apiKey;

  FoodDataService({required this.apiKey});

  Future<Map<String, dynamic>> searchFood(String foodName) async {
    final response = await http.get(
      Uri.parse('https://api.nal.usda.gov/fdc/v1/foods/search?api_key=$apiKey&query=$foodName'),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load food data');
    }
  }
}
