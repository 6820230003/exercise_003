import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'appbmi2.dart';
import 'theme_provider.dart'; // import ไฟล์ธีม

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class Workout {
  final String id;
  final String title;
  final int duration;
  final String date;
  Workout({required this.id, required this.title, required this.duration, required this.date});
}

final workoutListProvider = StateProvider<List<Workout>>((ref) => []);

// เปลี่ยน MyApp เป็น ConsumerWidget เพื่อให้ watch ธีมได้
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // คอยดูว่าตอนนี้ themeProvider เป็นโหมดไหน
    final currentTheme = ref.watch(themeProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Workout Tracker',
      themeMode: currentTheme, // กำหนด ThemeMode ตาม State
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.light),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.dark),
      ),
      home: const HomeScreen(),
    );
  }
}