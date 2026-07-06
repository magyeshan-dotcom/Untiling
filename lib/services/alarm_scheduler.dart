import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import 'notification_service.dart';
import 'timetable_service.dart';

class AlarmScheduler {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> scheduleToday() async {
    final now = DateTime.now();

    for (int period = 1; period <= 7; period++) {
      final endTime = TimetableService.getPeriodEndTime(now, period);

      if (endTime == null) continue;

      // 이미 지난 시간은 예약하지 않음
      if (endTime.isBefore(now)) continue;

      // 마지막 교시는 종료 알림
      if (period == 7) {
        await _notifications.zonedSchedule(
          100 + period,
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

      await _notifications.zonedSchedule(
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

  static Future<void> cancelAll() async {
    await _notifications.cancelAll();
  }
}