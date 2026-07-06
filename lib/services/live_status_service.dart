import 'time_service.dart';

class LiveStatusService {
  static String getTitle() {
    final now = DateTime.now();
    final minutes = now.hour * 60 + now.minute;

    final period = TimeService.currentPeriod();

    if (period != null) {
      return "📚 ${period.number}교시 수업 중";
    }

    // 점심시간 (12:50 ~ 13:50)
    if (minutes >= 770 && minutes < 830) {
      return "🍱 점심시간입니다.";
    }

    // 하교
    if (minutes >= 1000) {
      return "🏠 오늘 수업이 모두 끝났습니다.";
    }

    return "☕ 쉬는시간입니다.";
  }

  static String getSubtitle() {
    final now = DateTime.now();
    final minutes = now.hour * 60 + now.minute;

    final period = TimeService.currentPeriod();

    if (period != null) {
      final remain = TimeService.remainingMinutes();
      return "종료까지 ${remain}분 남았습니다.";
    }

    if (minutes >= 770 && minutes < 830) {
      return "맛있게 식사하세요!";
    }

    if (minutes >= 1000) {
      return "수고하셨습니다!";
    }

    return "다음 수업을 준비하세요.";
  }
}