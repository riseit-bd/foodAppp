class Food {
  final int? id;
  final String name;
  final double calories;
  final String date;

  Food({this.id, required this.name, required this.calories, required this.date});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'calories': calories,
      'date': date,
    };
  }
}
