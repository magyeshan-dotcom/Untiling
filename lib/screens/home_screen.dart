import 'package:flutter/material.dart';

import '../services/live_status_service.dart';
import '../services/storage_service.dart';
import '../services/time_service.dart';
import '../widgets/info_card.dart';
import 'timetable_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    final currentPeriod = TimeService.currentPeriod();
    final remaining = TimeService.remainingMinutes();
    final progress = TimeService.progress();

    final liveTitle = LiveStatusService.getTitle();
    final liveSubtitle = LiveStatusService.getSubtitle();

    String currentSubject = "";
    String currentRoom = "";

    if (currentPeriod != null) {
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

      currentSubject = StorageService.load<String>(
            "${day}_subject_${currentPeriod.number - 1}",
          ) ??
          "";

      currentRoom = StorageService.load<String>(
            "${day}_room_${currentPeriod.number - 1}",
          ) ??
          "";
    }

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "UNTILING",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                "${now.year}년 ${now.month}월 ${now.day}일",
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 25),

              InfoCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      currentPeriod == null
                          ? liveTitle
                          : "$liveTitle · ${currentSubject.isEmpty ? "미설정" : currentSubject}",
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      liveSubtitle,
                      style: const TextStyle(fontSize: 18),
                    ),

                    if (currentPeriod != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          currentRoom.isEmpty
                              ? "📍 교실 미설정"
                              : "📍 $currentRoom",
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),

                    const SizedBox(height: 20),

                    LinearProgressIndicator(
                      value: progress,
                      minHeight: 10,
                      borderRadius: BorderRadius.circular(20),
                    ),

                    const SizedBox(height: 8),

                    Text("${(progress * 100).toInt()}%"),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              const InfoCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "오늘 급식",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text("급식 API 연동 예정"),
                  ],
                ),
              ),

              const SizedBox(height: 25),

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