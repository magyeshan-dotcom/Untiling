import 'package:flutter/material.dart';

import '../widgets/current_class_card.dart';
import '../widgets/live_status_card.dart';
import '../widgets/meal_card.dart';
import '../widgets/next_class_card.dart';
import '../widgets/today_timetable_card.dart';
import 'settings_screen.dart';
import 'timetable_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    return Scaffold(
      appBar: AppBar(
        title: const Text("UNTILING"),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SettingsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${now.year}년 ${now.month}월 ${now.day}일",
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 24),

              const LiveStatusCard(),

              const SizedBox(height: 12),

              const CurrentClassCard(),

              const SizedBox(height: 12),

              const NextClassCard(),

              const SizedBox(height: 12),

              const TodayTimetableCard(),

              const SizedBox(height: 12),

              const MealCard(),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.edit_calendar),
                  label: const Text(
                    "시간표 설정",
                    style: TextStyle(fontSize: 18),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TimetableScreen(),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}