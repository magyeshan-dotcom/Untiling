import 'package:flutter/material.dart';

import '../services/meal_storage_service.dart';
import '../services/storage_service.dart';
import 'meal_upload_screen.dart';
import 'timetable_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _clearTimetable(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("시간표 초기화"),
        content: const Text(
          "저장된 모든 시간표를 삭제하시겠습니까?\n\n이 작업은 되돌릴 수 없습니다.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("취소"),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("삭제"),
          ),
        ],
      ),
    );

    if (result != true) return;

    await StorageService.clear();

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("시간표를 초기화했습니다."),
      ),
    );
  }

  Future<void> _clearMeal(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("급식 삭제"),
        content: const Text(
          "저장된 급식을 모두 삭제하시겠습니까?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("취소"),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("삭제"),
          ),
        ],
      ),
    );

    if (result != true) return;

    await MealStorageService.clear();

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("급식을 삭제했습니다."),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const version = "v1.0.0";

    return Scaffold(
      appBar: AppBar(
        title: const Text("설정"),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 12),

          ListTile(
            leading: const Icon(Icons.edit_calendar),
            title: const Text("시간표 설정"),
            subtitle: const Text("시간표를 입력하거나 수정합니다."),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const TimetableScreen(),
                ),
              );
            },
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.restaurant_menu),
            title: const Text("급식표 업로드"),
            subtitle: const Text("식단표 이미지를 업로드합니다."),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const MealUploadScreen(),
                ),
              );
            },
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.delete_outline),
            title: const Text("급식 데이터 삭제"),
            subtitle: const Text("저장된 급식을 모두 삭제합니다."),
            onTap: () => _clearMeal(context),
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.restore),
            title: const Text("시간표 초기화"),
            subtitle: const Text("저장된 시간표를 모두 삭제합니다."),
            onTap: () => _clearTimetable(context),
          ),

          const Divider(),

          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text("앱 버전"),
            subtitle: Text(version),
          ),

          const Divider(),

          const ListTile(
            leading: Icon(Icons.person_outline),
            title: Text("개발자"),
            subtitle: Text("Untiling Project"),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}