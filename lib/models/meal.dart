class Meal {
  final DateTime date;
  final List<String> menu;

  Meal({
    required this.date,
    required List<String> menu,
  }) : menu = List<String>.from(menu);

  Map<String, dynamic> toMap() {
    return {
      "date": date.toIso8601String(),
      "menu": menu,
    };
  }

  factory Meal.fromMap(Map<String, dynamic> map) {
    return Meal(
      date: DateTime.parse(map["date"] as String),
      menu: List<String>.from(map["menu"] as List),
    );
  }

  Meal copyWith({
    DateTime? date,
    List<String>? menu,
  }) {
    return Meal(
      date: date ?? this.date,
      menu: menu ?? List<String>.from(this.menu),
    );
  }

  @override
  String toString() {
    return "Meal(date: $date, menu: $menu)";
  }
}