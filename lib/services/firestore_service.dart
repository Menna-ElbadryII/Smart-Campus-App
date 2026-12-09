import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_profile.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

CollectionReference get _usersCol =>
    _db.collection('users');

  Future<void> createUserProfile(UserProfile profile) async {
    await _usersCol.doc(profile.uid).set(profile.toMap());
  }

  Stream<UserProfile?> streamUserProfile(String uid) {
    return _usersCol.doc(uid).snapshots().map((doc) {
      final data = doc.data();
      if (!doc.exists || data == null) return null;
      return UserProfile.fromMap(doc.id, data as Map<String, dynamic>);
    });
  }

  Future<void> updateUserProfile({
    required String uid,
    required String name,
    required String photoUrl,
  }) async {
  await _db.collection('users').doc(uid).set({
  'name': name,
  'photoUrl': photoUrl,
}, SetOptions(merge: true));
  }
}
