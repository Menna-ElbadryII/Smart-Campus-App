import 'package:firebase_database/firebase_database.dart';
import '../models/announcement.dart';

class RealtimeDbService {
  final DatabaseReference _ref =
      FirebaseDatabase.instance.ref('campus_announcements');

  Stream<List<Announcement>> streamAnnouncements() {
    return _ref.onValue.map((event) {
      final data = event.snapshot.value;
      if (data == null || data is! Map) {
        return <Announcement>[];
      }

      final list = <Announcement>[];

      data.forEach((key, value) {
        if (value is Map) {
          final announcement = Announcement.fromMap(key.toString(), value);
          // عرض العنصر إذا كان يحتوي على عنوان أو نص أو طابع زمني
          if (announcement.title.isNotEmpty ||
              announcement.body.isNotEmpty ||
              announcement.timestamp > 0) {
            list.add(announcement);
          }
        }
      });

      list.sort((a, b) => b.timestamp.compareTo(a.timestamp));
      return list;
    });
  }

  Future<void> addAnnouncement({
    required String title,
    required String body,
  }) async {
    final newRef = _ref.push();
    final announcement = Announcement(
      id: newRef.key ?? '',
      title: title.trim(),
      body: body.trim(),
      timestamp: DateTime.now().millisecondsSinceEpoch,
    );
    await newRef.set(announcement.toMap());
  }

  Future<void> updateAnnouncement({
    required String id,
    required String title,
    required String body,
  }) async {
    await _ref.child(id).update({
      'title': title.trim(),
      'body': body.trim(),
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    });
  }

  Future<void> deleteAnnouncement(String id) async {
    await _ref.child(id).remove();
  }
}