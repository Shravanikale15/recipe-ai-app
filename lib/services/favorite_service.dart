import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/recipe_model.dart';

class FavoriteService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  /// ❤️ ADD FAVORITE
  Future<void> addFavorite(Recipe recipe) async {
    final user = _auth.currentUser;

    if (user == null) return;

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('favorites')
        .doc(recipe.id.toString())
        .set({
      'id': recipe.id,
      'title': recipe.title,
      'imageUrl': recipe.imageUrl,
      'usedIngredients': recipe.usedIngredients,
      'missedIngredients': recipe.missedIngredients,
      'steps': recipe.steps,
      'isFavorite': true,
    });
  }

  /// ❌ REMOVE FAVORITE
  Future<void> removeFavorite(int recipeId) async {
    final user = _auth.currentUser;

    if (user == null) return;

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('favorites')
        .doc(recipeId.toString())
        .delete();
  }

  /// 🔥 CHECK FAVORITE
  Future<bool> isFavorite(int recipeId) async {
    final user = _auth.currentUser;

    if (user == null) return false;

    final doc = await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('favorites')
        .doc(recipeId.toString())
        .get();

    return doc.exists;
  }

  /// 📄 GET FAVORITES
  Stream<List<Recipe>> getFavorites() {
    final user = _auth.currentUser;

    if (user == null) {
      return const Stream.empty();
    }

    return _firestore
        .collection('users')
        .doc(user.uid)
        .collection('favorites')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map(
            (doc) {
          final data = doc.data();

          return Recipe(
            id: data['id'],
            title: data['title'],
            imageUrl: data['imageUrl'],

            usedIngredients:
            List<String>.from(
                data['usedIngredients'] ?? []),

            missedIngredients:
            List<String>.from(
                data['missedIngredients'] ?? []),

            steps:
            List<String>.from(
                data['steps'] ?? []),

            isFavorite: true,
          );
        },
      ).toList(),
    );
  }
}