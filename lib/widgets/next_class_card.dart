import 'package:flutter/material.dart';

import '../services/storage_service.dart';
import '../services/time_service.dart';
import 'info_card.dart';

class NextClassCard extends StatelessWidget {
  const NextClassCard({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    final currentPeriod = TimeService.currentPeriod();

    if (currentPeriod == null) {
      return const InfoCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "다음 수업",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "다음 수업 정보가 없습니다.",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      );
    }

    final nextIndex = currentPeriod.number;

    if (nextIndex >= 7) {
      return const InfoCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "다음 수업",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "오늘의 수업이 모두 끝났습니다.",
              style: TextStyle(fontSize: 16),
            ),
          ],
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

    final subject =
        StorageService.load<String>("${day}_subject_$nextIndex") ?? "";

    final room =
        StorageService.load<String>("${day}_room_$nextIndex") ?? "";

    return InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "다음 수업",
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
            room.isEmpty ? "📍 교실 미설정" : "📍 $room",
            style: const TextStyle(
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}