import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// ตรวจสอบชื่อไฟล์ import ให้ตรงกับที่คุณตั้งชื่อไว้
import 'package:app_003/pagea/appbmi2.dart'; 
import 'package:app_003/pagea/theme_provider.dart'; // เพิ่ม import ไฟล์ธีม

void main() {
  runApp(
    const ProviderScope( 
      child: MyApp(),
    ),
  );
}

// เปลี่ยนจาก StatelessWidget เป็น ConsumerWidget
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. เฝ้าดูสถานะธีมปัจจุบันจาก themeProvider
    final currentTheme = ref.watch(themeProvider);

    return MaterialApp(
      title: 'Workout Tracker',
      debugShowCheckedModeBanner: false, 
      
      // 2. กำหนด ThemeMode ตามสถานะใน Provider
      themeMode: currentTheme, 

      // 3. ตั้งค่าธีมสำหรับโหมดสว่าง (Light Mode)
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueAccent,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),

      // 4. ตั้งค่าธีมสำหรับโหมดมืด (Dark Mode)
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueAccent,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),

      home: const HomeScreen(), 
    );
  }
}