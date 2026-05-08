import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/recipe_model.dart';

class RecipeService {
  static const String _apiKey = '108c00104ebc4bc89d66ba669a1cc219';
  static const String _baseUrl = 'https://api.spoonacular.com';

  Future<List<Recipe>> findRecipesByIngredients(List<String> ingredients) async {
    final ingredientStr = ingredients.join(',');

    final url = Uri.parse(
      '$_baseUrl/recipes/findByIngredients'
          '?ingredients=$ingredientStr'
          '&number=10'
          '&ranking=1'
          '&ignorePantry=true'
          '&apiKey=$_apiKey',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Recipe.fromMap(e)).toList();
    } else {
      throw Exception(
        'Error ${response.statusCode}: ${response.body}',
      );
    }
  }

  Future<List<String>> getRecipeSteps(int recipeId) async {
    final url = Uri.parse(
      '$_baseUrl/recipes/$recipeId/analyzedInstructions?apiKey=$_apiKey',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data.isEmpty) return ["No steps available"];

      final steps = data[0]['steps'] as List;

      return steps.map((s) => s['step'].toString()).toList();
    } else {
      throw Exception('Failed to fetch steps');
    }
  }
  /// 🌍 GET EXPLORE RECIPES
  /// 🌍 EXPLORE RECIPES
  Future<List<Recipe>>
  getExploreRecipes() async {

    final url = Uri.parse(
      '$_baseUrl/recipes/random'
          '?number=20'
          '&apiKey=$_apiKey',
    );

    final response =
    await http.get(url);

    if (response.statusCode == 200) {

      final data =
      json.decode(response.body);

      final recipes =
      data['recipes'] as List;

      return recipes.map((recipe) {

        final extendedIngredients =
            recipe['extendedIngredients']
            as List? ?? [];

        final ingredients =
        extendedIngredients
            .map(
              (e) => e['name']
              .toString(),
        )
            .toList();

        return Recipe(
          id: recipe['id'],

          title:
          recipe['title'],

          imageUrl:
          recipe['image'] ?? '',

          usedIngredients:
          List<String>.from(
              ingredients),

          missedIngredients: [],

          steps: [],
        );

      }).toList();
    }

    throw Exception(
      'Error ${response.statusCode}: ${response.body}',
    );
  }
}
