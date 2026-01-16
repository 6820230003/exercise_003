import 'package:app_003/pagea/appbmi1.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'appbmi.dart';          // เพื่อเข้าถึง workoutListProvider
import 'appbmi3.dart';         // เพื่อไปหน้า Add/Edit
import 'theme_provider.dart';  // เพื่อเข้าถึง themeProvider

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. watch ข้อมูลกิจกรรม และ watch สถานะธีมปัจจุบัน
    final workouts = ref.watch(workoutListProvider);
    final currentTheme = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('รายการออกกำลังกาย'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        actions: [
          // 2. ปุ่มสำหรับสลับธีม (เพิ่มเข้ามาใหม่)
          IconButton(
            icon: Icon(
              currentTheme == ThemeMode.light ? Icons.dark_mode : Icons.light_mode,
            ),
            onPressed: () {
              // อัปเดตสถานะธีมผ่าน .notifier.state
              ref.read(themeProvider.notifier).state = 
                  currentTheme == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
            },
          ),
        ],
      ),
      body: workouts.isEmpty
          ? const Center(child: Text('ไม่มีกิจกรรมที่บันทึกไว้'))
          : ListView.builder(
              itemCount: workouts.length,
              itemBuilder: (context, index) {
                final item = workouts[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.fitness_center)),
                    title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('วันที่: ${item.date} | ${item.duration} นาที'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // ปุ่มแก้ไข: ส่งเฉพาะ ID ไปที่หน้า Edit
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.orange),
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EditWorkoutScreen(workoutId: item.id),
                            ),
                          ),
                        ),
                        // ปุ่มลบ: อัปเดต List ใหม่ผ่าน .notifier.state
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            ref.read(workoutListProvider.notifier).state = 
                                workouts.where((w) => w.id != item.id).toList();
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      // ปุ่มเพิ่มกิจกรรม
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AddWorkoutScreen()),
        ),
        label: const Text('เพิ่มกิจกรรม'),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
    );
  }
}