import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_link_service.dart';
import '../services/meal_storage_service.dart';
import 'info_card.dart';

class MealCard extends StatelessWidget {
  const MealCard({super.key});

  @override
  Widget build(BuildContext context) {
    final Meal? meal = MealStorageService.load(DateTime.now());

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () async {
        try {
          await MealLinkService.openMealPage();
        } catch (e) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("급식 페이지를 열 수 없습니다."),
              ),
            );
          }
        }
      },
      child: InfoCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "🍱 오늘 급식",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            if (meal == null)
              const Text(
                "터치하여 화정고 급식 게시판에서 확인하세요.",
                style: TextStyle(
                  fontSize: 16,
                ),
              )
            else
              ...meal.menu.map(
                (menu) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "• ",
                        style: TextStyle(fontSize: 16),
                      ),
                      Expanded(
                        child: Text(
                          menu,
                          style: const TextStyle(
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 12),

            const Row(
              children: [
                Icon(
                  Icons.open_in_new,
                  size: 18,
                  color: Colors.blue,
                ),
                SizedBox(width: 6),
                Expanded(
                  child: Text(
                    "터치하면 화정고 급식 게시판이 열립니다.",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}