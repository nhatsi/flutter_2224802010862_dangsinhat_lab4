import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CrudServices {
  final CollectionReference contacts =
      FirebaseFirestore.instance.collection('contacts');

  String? get userId => FirebaseAuth.instance.currentUser?.uid;

  Future<void> addContact({
    required String name,
    required String phone,
    required String email,
  }) async {
    final uid = userId;

    if (uid == null) {
      throw Exception('Người dùng chưa đăng nhập');
    }

    await contacts.add({
      'userId': uid,
      'name': name.trim(),
      'phone': phone.trim(),
      'email': email.trim(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot> getContacts() {
    final uid = userId;

    if (uid == null) {
      return const Stream.empty();
    }

    return contacts.where('userId', isEqualTo: uid).snapshots();
  }

  Future<void> updateContact({
    required String docId,
    required String name,
    required String phone,
    required String email,
  }) async {
    await contacts.doc(docId).update({
      'name': name.trim(),
      'phone': phone.trim(),
      'email': email.trim(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteContact(String docId) async {
    await contacts.doc(docId).delete();
  }
}