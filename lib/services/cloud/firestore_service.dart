import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? get currentUser => FirebaseAuth.instance.currentUser;

  Future<void> createNote({
    required String title,
    required String content,
  }) async {
    if (currentUser == null) {
      throw Exception("No user is logged in.");
    }

    final uid = currentUser!.uid;

    await _firestore.collection('users').doc(uid).collection('notes').add({
      'title': title,
      'content': content,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot> getNotes() {
    if (currentUser == null) {
      throw Exception("No user is logged in.");
    }

    return _firestore
        .collection('users')
        .doc(currentUser!.uid)
        .collection('notes')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> updateNote({
    required String documentId,
    required String title,
    required String content,
  }) async {
    if (currentUser == null) {
      throw Exception("No user is logged in.");
    }

    await _firestore
        .collection('users')
        .doc(currentUser!.uid)
        .collection('notes')
        .doc(documentId)
        .update({
          'title': title,
          'content': content,
          'updatedAt': FieldValue.serverTimestamp(),
        });
  }

  Future<void> deleteNote({required String documentId}) async {
    if (currentUser == null) {
      throw Exception("No user is logged in.");
    }

    await _firestore
        .collection('users')
        .doc(currentUser!.uid)
        .collection('notes')
        .doc(documentId)
        .delete();
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
  }
}
