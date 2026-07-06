import 'package:hive_flutter/hive_flutter.dart';

import '../models/meal.dart';

class MealStorageService {
  static const String boxName = "meal_box";

  static Future<void> init() async {
    if (!Hive.isBoxOpen(boxName)) {
      await Hive.openBox(boxName);
    }
  }

  static Box get _box => Hive.box(boxName);

  static Future<void> save(Meal meal) async {
    await _box.put(
      _key(meal.date),
      meal.toMap(),
    );
  }

  static Meal? load(DateTime date) {
    final data = _box.get(_key(date));

    if (data == null) return null;

    return Meal.fromMap(
      Map<String, dynamic>.from(data),
    );
  }

  static Future<void> delete(DateTime date) async {
    await _box.delete(_key(date));
  }

  static Future<void> clear() async {
    await _box.clear();
  }

  static bool contains(DateTime date) {
    return _box.containsKey(_key(date));
  }

  static String _key(DateTime date) {
    return "${date.year.toString().padLeft(4, '0')}-"
        "${date.month.toString().padLeft(2, '0')}-"
        "${date.day.toString().padLeft(2, '0')}";
  }
}