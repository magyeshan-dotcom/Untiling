import 'subject.dart';

class DaySchedule {
  final List<Subject> periods;

  const DaySchedule({
    required this.periods,
  });

  Map<String, dynamic> toMap() {
    return {
      "periods": periods.map((e) => e.toMap()).toList(),
    };
  }

  factory DaySchedule.fromMap(Map<dynamic, dynamic> map) {
    final list = map["periods"] as List? ?? [];

    return DaySchedule(
      periods: list
          .map((e) => Subject.fromMap(Map<dynamic, dynamic>.from(e)))
          .toList(),
    );
  }
}