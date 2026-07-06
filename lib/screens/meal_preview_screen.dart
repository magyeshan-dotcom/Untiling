import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_storage_service.dart';

class MealPreviewScreen extends StatefulWidget {
  final List<Meal> meals;

  const MealPreviewScreen({
    super.key,
    required this.meals,
  });

  @override
  State<MealPreviewScreen> createState() => _MealPreviewScreenState();
}

class _MealPreviewScreenState extends State<MealPreviewScreen> {
  late List<Meal> meals;

  @override
  void initState() {
    super.initState();
    meals = widget.meals;
  }

  Future<void> save() async {
    for (final meal in meals) {
      await MealStorageService.save(meal);
    }

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("급식을 저장했습니다."),
      ),
    );

    Navigator.pop(context, true);
  }

  void editMenu(int mealIndex, int menuIndex) {
    final controller = TextEditingController(
      text: meals[mealIndex].menu[menuIndex],
    );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("메뉴 수정"),
        content: TextField(
          controller: controller,
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("취소"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                meals[mealIndex].menu[menuIndex] = controller.text.trim();
              });

              Navigator.pop(context);
            },
            child: const Text("확인"),
          ),
        ],
      ),
    );
  }

  Widget buildMeal(int mealIndex) {
    final meal = meals[mealIndex];

    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "${meal.date.month}월 ${meal.date.day}일",
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            ...List.generate(
              meal.menu.length,
              (menuIndex) => ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(meal.menu[menuIndex]),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    editMenu(mealIndex, menuIndex);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("급식 확인"),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: save,
        icon: const Icon(Icons.save),
        label: const Text("저장"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: meals.length,
        itemBuilder: (_, index) => buildMeal(index),
      ),
    );
  }
}