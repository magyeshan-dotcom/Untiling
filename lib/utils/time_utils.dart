class TimeUtils {

  static int nowMinutes() {
    final now = DateTime.now();

    return now.hour * 60 + now.minute;
  }

}