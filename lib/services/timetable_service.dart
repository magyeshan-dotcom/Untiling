class TimetableService {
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
}