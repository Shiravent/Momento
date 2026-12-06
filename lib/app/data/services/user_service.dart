import 'package:cloud_firestore/cloud_firestore.dart';

class UserService {
  static final _col = FirebaseFirestore.instance.collection('users');

  Future<void> insertNewUser(
    String uid,
    String username,
    String email, [
    String? photoUrl,
  ]) async {
    final ref = _col.doc(uid);
    final snap = await ref.get();

    if (snap.exists) return;

    await ref.set({
      'username': username,
      'email': email,
      'photoUrl': photoUrl,
      'created_at': FieldValue.serverTimestamp(),
    });
  }
}
