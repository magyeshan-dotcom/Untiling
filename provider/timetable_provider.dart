import 'package:flutter/material.dart';

import '../services/storage_service.dart';

class TimetableProvider extends ChangeNotifier {
  Future<void> saveTimetable(
    String day,
    List<String> subjects,
    List<String> rooms,
  ) async {
    for (int i = 0; i < 7; i++) {
      await StorageService.save(
        "${day}_subject_$i",
        subjects[i],
      );

      await StorageService.save(
        "${day}_room_$i",
        rooms[i],
      );
    }

    notifyListeners();
  }

  String subject(String day, int period) {
    return StorageService.load<String>(
          "${day}_subject_$period",
        ) ??
        "";
  }

  String room(String day, int period) {
    return StorageService.load<String>(
          "${day}_room_$period",
        ) ??
        "";
  }
}