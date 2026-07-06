import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'screens/home_screen.dart';
import 'services/alarm_scheduler.dart';
import 'services/meal_storage_service.dart';
import 'services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Hive 초기화
  await Hive.initFlutter();

  // 시간표 저장소
  await Hive.openBox('untiling');

  // 급식 저장소
  await MealStorageService.init();

  // 알림 초기화
  await NotificationService.init();

  // 오늘 알림 예약
  await AlarmScheduler.scheduleToday();

  runApp(const UntilingApp());
}

class UntilingApp extends StatelessWidget {
  const UntilingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Untiling',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}