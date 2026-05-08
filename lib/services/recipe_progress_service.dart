import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RecipeProgressService {

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  /// ✅ MARK RECIPE COMPLETED
  Future<void> markRecipeCompleted(
      int recipeId,
      String recipeTitle,
      ) async {

    final user = _auth.currentUser;

    if (user == null) return;

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('completedRecipes')
        .doc(recipeId.toString())
        .set({

      'recipeId': recipeId,
      'title': recipeTitle,

      'completedAt':
      FieldValue.serverTimestamp(),
    });
  }

  /// 🔥 GET COMPLETED COUNT
  Stream<int> getCompletedCount() {

    final user = _auth.currentUser;

    if (user == null) {
      return const Stream.empty();
    }

    return _firestore
        .collection('users')
        .doc(user.uid)
        .collection('completedRecipes')
        .snapshots()
        .map(
          (snapshot) =>
      snapshot.docs.length,
    );
  }
}