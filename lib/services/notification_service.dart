import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'notification_service.dart';
import 'timetable_service.dart';

class AlarmScheduler {
  /// 오늘 하루 알림 예약
  static Future<void> scheduleToday() async {
    // 기존 예약 삭제
    await NotificationService.cancelAll();

    final now = DateTime.now();

    for (int period = 1; period <= 7; period++) {
      final endTime = TimetableService.getPeriodEndTime(now, period);

      if (endTime == null) continue;

      // 이미 지난 시간은 예약하지 않음
      if (endTime.isBefore(now)) continue;

      // 마지막 교시
      if (period == 7) {
        await NotificationService.notifications.zonedSchedule(
          100,
          "🎉 오늘 수업 종료",
          "오늘도 수고하셨습니다.",
          tz.TZDateTime.from(endTime, tz.local),
          const NotificationDetails(
            android: NotificationService.androidDetails,
          ),
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        );
        continue;
      }

      final next = TimetableService.getNextClass(endTime);

      if (next == null) continue;

      await NotificationService.notifications.zonedSchedule(
        period,
        "🔔 ${period}교시 종료",
        "다음 교시\n📚 ${next.subject}\n🏫 ${next.room}",
        tz.TZDateTime.from(endTime, tz.local),
        const NotificationDetails(
          android: NotificationService.androidDetails,
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      );
    }
  }

  /// 모든 예약 알림 삭제
  static Future<void> cancelAll() async {
    await NotificationService.notifications.cancelAll();
  }
}