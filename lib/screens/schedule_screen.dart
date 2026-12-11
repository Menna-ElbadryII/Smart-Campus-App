import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/course_item.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  Box<CourseItem>? _box;
  bool _isLoadingBox = true;

  @override
  void initState() {
    super.initState();
    _initUserBox();
  }

  String _resolveBoxName() {
    final user = FirebaseAuth.instance.currentUser;
    final uid = user?.uid.trim();
    if (uid != null && uid.isNotEmpty) {
      final safeUid = uid.replaceAll(RegExp(r'[^a-zA-Z0-9_]'), '_');
      return 'schedule_$safeUid';
    }

    final email = user?.email?.trim().toLowerCase();
    if (email != null && email.isNotEmpty) {
      final safeEmail = email.replaceAll(RegExp(r'[^a-z0-9_]'), '_');
      return 'schedule_$safeEmail';
    }

    return 'schedule_guest';
  }

  Future<void> _initUserBox() async {
    final boxName = _resolveBoxName();
    final openedBox = Hive.isBoxOpen(boxName)
        ? Hive.box<CourseItem>(boxName)
        : await Hive.openBox<CourseItem>(boxName);

    if (!mounted) return;
    setState(() {
      _box = openedBox;
      _isLoadingBox = false;
    });
  }

  void _openCourseForm({CourseItem? existing}) {
    final box = _box;
    if (box == null) return;

    final nameCtrl = TextEditingController(text: existing?.courseName ?? '');
    final dayCtrl = TextEditingController(text: existing?.day ?? 'Sunday');
    final timeCtrl = TextEditingController(text: existing?.time ?? '10:00 - 11:30');
    final roomCtrl = TextEditingController(text: existing?.room ?? 'Hall 101');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(existing == null ? 'Add Class' : 'Edit Class'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Course Name'),
              ),
              TextField(
                controller: dayCtrl,
                decoration: const InputDecoration(labelText: 'Day'),
              ),
              TextField(
                controller: timeCtrl,
                decoration: const InputDecoration(labelText: 'Time'),
              ),
              TextField(
                controller: roomCtrl,
                decoration: const InputDecoration(labelText: 'Room'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              if (nameCtrl.text.trim().isEmpty) return;
              final id = existing?.id ??
                  DateTime.now().microsecondsSinceEpoch.toString();
              final item = CourseItem(
                id: id,
                courseName: nameCtrl.text.trim(),
                day: dayCtrl.text.trim(),
                time: timeCtrl.text.trim(),
                room: roomCtrl.text.trim(),
              );
              await box.put(id, item);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final box = _box;

    return Scaffold(
      appBar: AppBar(title: const Text('Class Schedule')),
      floatingActionButton: FloatingActionButton(
        onPressed: box == null ? null : () => _openCourseForm(),
        child: const Icon(Icons.add),
      ),
      body: _isLoadingBox || box == null
          ? const Center(child: CircularProgressIndicator())
          : ValueListenableBuilder<Box<CourseItem>>(
              valueListenable: box.listenable(),
              builder: (context, currentBox, _) {
                final courses = currentBox.values.toList();
                if (courses.isEmpty) {
                  return const Center(
                    child: Text('No classes saved yet. Tap + to add one.'),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: courses.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final course = courses[index];
                    return Card(
                      child: ListTile(
                        title: Text(
                          course.courseName,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text('${course.day} • ${course.time} • ${course.room}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit_outlined),
                              onPressed: () => _openCourseForm(existing: course),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => currentBox.delete(course.id),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}