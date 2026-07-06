import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class TimetableEditor extends StatefulWidget {
  final String day;

  const TimetableEditor({
    super.key,
    required this.day,
  });

  @override
  State<TimetableEditor> createState() => _TimetableEditorState();
}

class _TimetableEditorState extends State<TimetableEditor> {
  late List<TextEditingController> subjectControllers;
  late List<TextEditingController> roomControllers;

  @override
  void initState() {
    super.initState();

    subjectControllers =
        List.generate(7, (_) => TextEditingController());

    roomControllers =
        List.generate(7, (_) => TextEditingController());

    loadTimetable();
  }

  void loadTimetable() {
    for (int i = 0; i < 7; i++) {
      subjectControllers[i].text =
          StorageService.load<String>("${widget.day}_subject_$i") ?? "";

      roomControllers[i].text =
          StorageService.load<String>("${widget.day}_room_$i") ?? "";
    }
  }

  Future<void> saveTimetable() async {
    for (int i = 0; i < 7; i++) {
      await StorageService.save(
        "${widget.day}_subject_$i",
        subjectControllers[i].text,
      );

      await StorageService.save(
        "${widget.day}_room_$i",
        roomControllers[i].text,
      );
    }

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("저장되었습니다."),
      ),
    );
  }

  @override
  void dispose() {
    for (final controller in subjectControllers) {
      controller.dispose();
    }

    for (final controller in roomControllers) {
      controller.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          widget.day,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),

        for (int i = 0; i < 7; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: Row(
              children: [
                SizedBox(
                  width: 60,
                  child: Text("${i + 1}교시"),
                ),
                const SizedBox(width: 10),

                Expanded(
                  child: TextField(
                    controller: subjectControllers[i],
                    decoration: InputDecoration(
                      hintText: "과목",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: TextField(
                    controller: roomControllers[i],
                    decoration: InputDecoration(
                      hintText: "교실",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

        const SizedBox(height: 20),

        SizedBox(
          height: 50,
          child: ElevatedButton(
            onPressed: saveTimetable,
            child: const Text("저장"),
          ),
        ),
      ],
    );
  }
}