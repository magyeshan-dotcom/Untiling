import 'package:flutter/material.dart';

import '../widgets/timetable_editor.dart';

class TimetableScreen extends StatelessWidget {
  const TimetableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("시간표 설정"),
          bottom: const TabBar(
            tabs: [
              Tab(text: "월"),
              Tab(text: "화"),
              Tab(text: "수"),
              Tab(text: "목"),
              Tab(text: "금"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            TimetableEditor(day: "월요일"),
            TimetableEditor(day: "화요일"),
            TimetableEditor(day: "수요일"),
            TimetableEditor(day: "목요일"),
            TimetableEditor(day: "금요일"),
          ],
        ),
      ),
    );
  }
}