import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/recipe_model.dart';

class RecentRecipeService {

  static const String recentKey =
      "recent_recipe";

  /// SAVE
  static Future<void> saveRecentRecipe(
      Recipe recipe) async {

    final prefs =
    await SharedPreferences.getInstance();

    final data = jsonEncode({

      "id": recipe.id,

      "title": recipe.title,

      "imageUrl": recipe.imageUrl,

      "usedIngredients":
      recipe.usedIngredients,

      "missedIngredients":
      recipe.missedIngredients,

      "steps": recipe.steps,
    });

    await prefs.setString(
      recentKey,
      data,
    );
  }

  /// LOAD
  static Future<Recipe?> getRecentRecipe() async {

    final prefs =
    await SharedPreferences.getInstance();

    final jsonString =
    prefs.getString(recentKey);

    if (jsonString == null) {
      return null;
    }

    final data =
    jsonDecode(jsonString);

    return Recipe(
      id: data["id"],

      title: data["title"],

      imageUrl:
      data["imageUrl"] ?? "",

      usedIngredients:
      List<String>.from(
          data["usedIngredients"] ?? []),

      missedIngredients:
      List<String>.from(
          data["missedIngredients"] ?? []),

      steps:
      List<String>.from(
          data["steps"] ?? []),
    );
  }
}