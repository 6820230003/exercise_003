import 'package:app_003/pagea/appbmi1.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'appbmi.dart';

// --- หน้าจอเพิ่มกิจกรรม (AddWorkoutScreen) ---
class AddWorkoutScreen extends ConsumerWidget {
  const AddWorkoutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final titleController = TextEditingController();
    final durationController = TextEditingController();
    final dateController = TextEditingController(text: "2026-01-09");

    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มกิจกรรมใหม่')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(labelText: 'ชื่อกิจกรรม')),
            TextField(controller: durationController, decoration: const InputDecoration(labelText: 'เวลา (นาที)'), keyboardType: TextInputType.number),
            TextField(controller: dateController, decoration: const InputDecoration(labelText: 'วันที่')),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      final newItem = Workout(
                        id: DateTime.now().toString(),
                        title: titleController.text,
                        duration: int.tryParse(durationController.text) ?? 0,
                        date: dateController.text,
                      );
                      // เพิ่มข้อมูลผ่าน .notifier.state
                      ref.read(workoutListProvider.notifier).state = [...ref.read(workoutListProvider), newItem];
                      Navigator.pop(context);
                    },
                    child: const Text('บันทึก'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('ยกเลิก'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

// --- หน้าจอแก้ไขกิจกรรม (EditWorkoutScreen) ---
class EditWorkoutScreen extends ConsumerStatefulWidget {
  final String workoutId; // รับเฉพาะ ID
  const EditWorkoutScreen({super.key, required this.workoutId});

  @override
  ConsumerState<EditWorkoutScreen> createState() => _EditWorkoutScreenState();
}

class _EditWorkoutScreenState extends ConsumerState<EditWorkoutScreen> {
  late TextEditingController _titleController;
  late TextEditingController _durationController;
  late TextEditingController _dateController;

  @override
  void initState() {
    super.initState();
    // โหลดข้อมูลจาก Provider โดยใช้ ID ในขั้นตอนนี้
    final workout = ref.read(workoutListProvider).firstWhere((w) => w.id == widget.workoutId);
    _titleController = TextEditingController(text: workout.title);
    _durationController = TextEditingController(text: workout.duration.toString());
    _dateController = TextEditingController(text: workout.date);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('แก้ไขกิจกรรม')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _titleController, decoration: const InputDecoration(labelText: 'ชื่อกิจกรรม')),
            TextField(controller: _durationController, decoration: const InputDecoration(labelText: 'เวลา (นาที)'), keyboardType: TextInputType.number),
            TextField(controller: _dateController, decoration: const InputDecoration(labelText: 'วันที่')),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // อัปเดตข้อมูลผ่าน .notifier.state
                      ref.read(workoutListProvider.notifier).state = ref.read(workoutListProvider).map((w) {
                        return w.id == widget.workoutId
                            ? Workout(id: w.id, title: _titleController.text, duration: int.parse(_durationController.text), date: _dateController.text)
                            : w;
                      }).toList();
                      Navigator.pop(context);
                    },
                    child: const Text('บันทึก'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('ยกเลิก'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}