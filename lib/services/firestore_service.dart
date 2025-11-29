import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference users = FirebaseFirestore.instance.collection(
    'users',
  );

  // CREATE
  Future<void> addUser(String name, String description) {
    return users.add({
      'name': name,
      'description': description,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // READ
  Stream<QuerySnapshot> getUsers() {
    return users.orderBy('createdAt', descending: true).snapshots();
  }

  // UPDATE - TAMBAHKAN INI
  Future<void> updateUser(String id, String name, String description) {
    return users.doc(id).update({'name': name, 'description': description});
  }

  // DELETE - TAMBAHKAN INI
  Future<void> deleteUser(String id) {
    return users.doc(id).delete();
  }
}
