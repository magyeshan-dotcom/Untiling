import '../models/period.dart';
import '../utils/constants.dart';

class TimeService {
  /// "09:10" -> 550
  static int _toMinutes(String time) {
    final parts = time.split(":");
    return int.parse(parts[0]) * 60 + int.parse(parts[1]);
  }

  static int _nowMinutes() {
    final now = DateTime.now();
    return now.hour * 60 + now.minute;
  }

  /// 현재 진행 중인 교시
  static Period? currentPeriod() {
    final now = _nowMinutes();

    for (final period in periods) {
      final start = _toMinutes(period.start);
      final end = _toMinutes(period.end);

      if (now >= start && now < end) {
        return period;
      }
    }

    return null;
  }

  /// 다음 교시
  static Period? nextPeriod() {
    final now = _nowMinutes();

    for (final period in periods) {
      if (now < _toMinutes(period.start)) {
        return period;
      }
    }

    return null;
  }

  /// 남은 시간(분)
  static int remainingMinutes() {
    final period = currentPeriod();

    if (period == null) return 0;

    final now = _nowMinutes();
    final end = _toMinutes(period.end);

    return end - now;
  }

  /// 진행률 (0~1)
  static double progress() {
    final period = currentPeriod();

    if (period == null) return 0;

    final start = _toMinutes(period.start);
    final end = _toMinutes(period.end);
    final now = _nowMinutes();

    return ((now - start) / (end - start)).clamp(0.0, 1.0);
  }

  /// 쉬는시간 여부
  static bool isBreakTime() {
    return currentPeriod() == null;
  }
}