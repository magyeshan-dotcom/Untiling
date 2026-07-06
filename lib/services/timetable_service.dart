import 'storage_service.dart';

class NextClassInfo {
  final int period;
  final String subject;
  final String room;

  const NextClassInfo({
    required this.period,
    required this.subject,
    required this.room,
  });
}

class TimetableService {
  /// 현재 교시
  static int getCurrentPeriod(DateTime now) {
    final minutes = now.hour * 60 + now.minute;

    if (minutes >= 540 && minutes < 590) return 1; // 09:00~09:50
    if (minutes >= 600 && minutes < 650) return 2; // 10:00~10:50
    if (minutes >= 660 && minutes < 710) return 3; // 11:00~11:50
    if (minutes >= 720 && minutes < 770) return 4; // 12:00~12:50
    if (minutes >= 830 && minutes < 880) return 5; // 13:50~14:40
    if (minutes >= 890 && minutes < 940) return 6; // 14:50~15:40
    if (minutes >= 950 && minutes < 1000) return 7; // 15:50~16:40

    return 0;
  }

  /// 오늘 요일
  static String getToday() {
    switch (DateTime.now().weekday) {
      case DateTime.monday:
        return "월요일";
      case DateTime.tuesday:
        return "화요일";
      case DateTime.wednesday:
        return "수요일";
      case DateTime.thursday:
        return "목요일";
      case DateTime.friday:
        return "금요일";
      default:
        return "";
    }
  }

  /// 다음 교시 정보
  static NextClassInfo? getNextClass() {
    final today = getToday();

    if (today.isEmpty) return null;

    final current = getCurrentPeriod(DateTime.now());

    // 수업시간이 아니거나 마지막 교시 이후
    if (current == 0 || current >= 7) {
      return null;
    }

    final next = current + 1;

    final subject =
        StorageService.load<String>("${today}_subject_${next - 1}") ?? "";

    final room =
        StorageService.load<String>("${today}_room_${next - 1}") ?? "";

    if (subject.isEmpty) return null;

    return NextClassInfo(
      period: next,
      subject: subject,
      room: room,
    );
  }

  /// 마지막 교시인지
  static bool isLastPeriod() {
    return getCurrentPeriod(DateTime.now()) == 7;
  }
}