import 'package:flutter/material.dart';

import '../services/storage_service.dart';
import '../services/time_service.dart';

class CurrentClassCard extends StatelessWidget {
  const CurrentClassCard({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    final currentPeriod = TimeService.currentPeriod();
    final remaining = TimeService.remainingMinutes();
    final progress = TimeService.progress();

    if (currentPeriod == null) {
      return Card(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "현재 수업",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text("현재 진행 중인 수업이 없습니다."),
            ],
          ),
        ),
      );
    }

    const weekday = [
      "",
      "월요일",
      "화요일",
      "수요일",
      "목요일",
      "금요일",
      "",
    ];

    final day = weekday[now.weekday];
    final index = currentPeriod.number - 1;

    final subject =
        StorageService.load<String>("${day}_subject_$index") ?? "";

    final room =
        StorageService.load<String>("${day}_room_$index") ?? "";

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "현재 수업",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              subject.isEmpty ? "미설정" : subject,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              room.isEmpty ? "교실 미설정" : "📍 $room",
            ),

            const SizedBox(height: 15),

            Text("종료까지 ${remaining}분"),

            const SizedBox(height: 15),

            LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              borderRadius: BorderRadius.circular(30),
            ),

            const SizedBox(height: 8),

            Text("${(progress * 100).toInt()}%"),
          ],
        ),
      ),
    );
  }
}