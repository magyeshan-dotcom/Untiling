import 'day_schedule.dart';

class Timetable {
  final DaySchedule monday;
  final DaySchedule tuesday;
  final DaySchedule wednesday;
  final DaySchedule thursday;
  final DaySchedule friday;

  const Timetable({
    required this.monday,
    required this.tuesday,
    required this.wednesday,
    required this.thursday,
    required this.friday,
  });

  Map<String, dynamic> toMap() {
    return {
      "monday": monday.toMap(),
      "tuesday": tuesday.toMap(),
      "wednesday": wednesday.toMap(),
      "thursday": thursday.toMap(),
      "friday": friday.toMap(),
    };
  }

  factory Timetable.fromMap(Map<dynamic, dynamic> map) {
    return Timetable(
      monday: DaySchedule.fromMap(Map<dynamic, dynamic>.from(map["monday"])),
      tuesday: DaySchedule.fromMap(Map<dynamic, dynamic>.from(map["tuesday"])),
      wednesday: DaySchedule.fromMap(Map<dynamic, dynamic>.from(map["wednesday"])),
      thursday: DaySchedule.fromMap(Map<dynamic, dynamic>.from(map["thursday"])),
      friday: DaySchedule.fromMap(Map<dynamic, dynamic>.from(map["friday"])),
    );
  }
}