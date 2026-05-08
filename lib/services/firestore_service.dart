import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // USER
  Future<void> saveUser(String uid, String email, String name) async {
    await _db.collection("users").doc(uid).set({
      "email": email,
      "name": name,
      "preferences": {
        "diet": "",
        "cuisine": "",
        "allergies": [],
      }
    });
  }

  Future<void> updatePreferences(
      String uid,
      String diet,
      List<String> allergies,
      String cuisine,
      ) async {
    await _db.collection("users").doc(uid).update({
      "preferences": {
        "diet": diet,
        "allergies": allergies,
        "cuisine": cuisine,
      }
    });
  }

  // FAVORITES
  Future<void> addFavorite(String uid, Map<String, dynamic> recipe) async {
    await _db
        .collection("users")
        .doc(uid)
        .collection("favorites")
        .doc(recipe['id'].toString())
        .set(recipe);
  }

  Future<void> removeFavorite(String uid, String recipeId) async {
    await _db
        .collection("users")
        .doc(uid)
        .collection("favorites")
        .doc(recipeId)
        .delete();
  }

  Stream<QuerySnapshot> getFavorites(String uid) {
    return _db
        .collection("users")
        .doc(uid)
        .collection("favorites")
        .snapshots();
  }

  // RECENTLY VIEWED
  Future<void> addRecentlyViewed(String uid, Map<String, dynamic> recipe) async {
    await _db
        .collection("users")
        .doc(uid)
        .collection("recentlyViewed")
        .doc(recipe['id'].toString())
        .set({
      ...recipe,
      "timestamp": FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot> getRecentlyViewed(String uid) {
    return _db
        .collection("users")
        .doc(uid)
        .collection("recentlyViewed")
        .orderBy("timestamp", descending: true)
        .snapshots();
  }
}