import 'package:flutter/material.dart';

import '../services/storage_service.dart';
import '../services/time_service.dart';
import '../utils/constants.dart';
import 'info_card.dart';

class TodayTimetableCard extends StatelessWidget {
  const TodayTimetableCard({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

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
    final current = TimeService.currentPeriod();

    return InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "📅 오늘 시간표",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          for (final period in periods)
            Builder(
              builder: (_) {
                final index = period.number - 1;

                final subject =
                    StorageService.load<String>(
                          "${day}_subject_$index",
                        ) ??
                        "";

                final room =
                    StorageService.load<String>(
                          "${day}_room_$index",
                        ) ??
                        "";

                String icon = " ";

                if (current != null) {
                  if (period.number < current.number) {
                    icon = "✔";
                  } else if (period.number == current.number) {
                    icon = "▶";
                  }
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 25,
                        child: Text(icon),
                      ),

                      Expanded(
                        child: Text(
                          "${period.number}교시  "
                          "${subject.isEmpty ? "미설정" : subject}",
                          style: TextStyle(
                            fontWeight:
                                period.number == current?.number
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                          ),
                        ),
                      ),

                      Text(
                        room.isEmpty ? "-" : room,
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}