import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  int? _age;
  double? _weight;
  double? _height;
  String? _activityLevel;
  String? _gender;

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _age = prefs.getInt('age');
      _weight = prefs.getDouble('weight');
      _height = prefs.getDouble('height');
      _activityLevel = prefs.getString('activityLevel');
      _gender = prefs.getString('gender');
    });
  }

  Future<void> _saveProfileData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('age', _age!);
    await prefs.setDouble('weight', _weight!);
    await prefs.setDouble('height', _height!);
    await prefs.setString('activityLevel', _activityLevel!);
    await prefs.setString('gender', _gender!);
  }

  double _calculateBMR() {
    if (_age == null || _weight == null || _height == null || _gender == null) {
      return 0;
    }
    if (_gender == 'Male') {
      return 10 * _weight! + 6.25 * _height! - 5 * _age! + 5;
    } else {
      return 10 * _weight! + 6.25 * _height! - 5 * _age! - 161;
    }
  }

  double _calculateDailyCalories() {
    final bmr = _calculateBMR();
    switch (_activityLevel) {
      case 'Sedentary':
        return bmr * 1.2;
      case 'Lightly active':
        return bmr * 1.375;
      case 'Moderately active':
        return bmr * 1.55;
      case 'Very active':
        return bmr * 1.725;
      default:
        return bmr;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            TextFormField(
              initialValue: _age?.toString(),
              decoration: const InputDecoration(labelText: 'Age'),
              keyboardType: TextInputType.number,
              onSaved: (value) => _age = int.tryParse(value!),
            ),
            TextFormField(
              initialValue: _weight?.toString(),
              decoration: const InputDecoration(labelText: 'Weight (kg)'),
              keyboardType: TextInputType.number,
              onSaved: (value) => _weight = double.tryParse(value!),
            ),
            TextFormField(
              initialValue: _height?.toString(),
              decoration: const InputDecoration(labelText: 'Height (cm)'),
              keyboardType: TextInputType.number,
              onSaved: (value) => _height = double.tryParse(value!),
            ),
            DropdownButtonFormField<String>(
              value: _gender,
              decoration: const InputDecoration(labelText: 'Gender'),
              items: ['Male', 'Female']
                  .map((label) => DropdownMenuItem(
                        value: label,
                        child: Text(label),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _gender = value;
                });
              },
            ),
            DropdownButtonFormField<String>(
              value: _activityLevel,
              decoration: const InputDecoration(labelText: 'Activity Level'),
              items: ['Sedentary', 'Lightly active', 'Moderately active', 'Very active']
                  .map((label) => DropdownMenuItem(
                        value: label,
                        child: Text(label),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _activityLevel = value;
                });
              },
            ),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  _formKey.currentState!.save();
                  _saveProfileData();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Profile saved!')),
                  );
                }
              },
              child: const Text('Save'),
            ),
            const SizedBox(height: 20),
            Text('Daily Calorie Goal: ${_calculateDailyCalories().toStringAsFixed(0)}'),
          ],
        ),
      ),
    );
  }
}
