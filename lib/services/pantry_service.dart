import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/pantry_item.dart';

class PantryService {

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  /// 📦 ADD ITEM
  Future<void> addPantryItem(
      PantryItem item) async {

    final user = _auth.currentUser;

    if (user == null) return;

    await _firestore
        .collection("users")
        .doc(user.uid)
        .collection("pantry")
        .doc(item.id)
        .set(item.toMap());
  }

  /// ❌ DELETE ITEM
  Future<void> deletePantryItem(
      String itemId) async {

    final user = _auth.currentUser;

    if (user == null) return;

    await _firestore
        .collection("users")
        .doc(user.uid)
        .collection("pantry")
        .doc(itemId)
        .delete();
  }

  /// 📄 GET ALL ITEMS
  Stream<List<PantryItem>> getPantryItems() {

    final user = _auth.currentUser;

    if (user == null) {
      return const Stream.empty();
    }

    return _firestore
        .collection("users")
        .doc(user.uid)
        .collection("pantry")
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map(
            (doc) {

          return PantryItem.fromMap(
              doc.data());
        },
      ).toList(),
    );
  }
}