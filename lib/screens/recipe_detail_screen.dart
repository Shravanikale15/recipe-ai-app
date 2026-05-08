import 'package:flutter/material.dart';
import '../models/recipe_model.dart';
import '../services/recipe_service.dart';
import 'cooking_mode_screen.dart';
import '../services/recipe_progress_service.dart';
import '../services/favorite_service.dart';
import '../services/recent_recipe_service.dart';
class RecipeDetailScreen extends StatefulWidget {
  final Recipe recipe;

  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  bool isLoading = false;
  @override
  @override
  void initState() {
    super.initState();

    saveRecent();
  }

  Future<void> saveRecent() async {

    await RecentRecipeService
        .saveRecentRecipe(widget.recipe);
  }
  Future<void> startCooking() async {
    setState(() => isLoading = true);

    try {
      final service = RecipeService();
      final steps = await service.getRecipeSteps(widget.recipe.id);

      final updatedRecipe = Recipe(
        id: widget.recipe.id,
        title: widget.recipe.title,
        imageUrl: widget.recipe.imageUrl,
        usedIngredients: widget.recipe.usedIngredients,
        missedIngredients: widget.recipe.missedIngredients,
        steps: steps,
      );

      if (!mounted) return;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CookingModeScreen(recipe: updatedRecipe),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to load steps")),
      );
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final recipe = widget.recipe;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Stack(
        children: [
          // IMAGE
          SizedBox(
            height: 260,
            width: double.infinity,
            child: recipe.imageUrl.isNotEmpty
                ? Image.network(recipe.imageUrl, fit: BoxFit.cover)
                : Container(color: Colors.grey),
          ),

          // CONTENT CARD
          DraggableScrollableSheet(
            initialChildSize: 0.65,
            maxChildSize: 0.95,
            minChildSize: 0.6,
            builder: (_, controller) {
              return Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: ListView(
                  controller: controller,
                  children: [
                    Text(
                      recipe.title,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),

                    const Text("Ingredients",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),

                    ...recipe.allIngredients
                        .map((e) => Text("• $e"))
                        .toList(),

                    const SizedBox(height: 30),

                    ElevatedButton(
                      onPressed: isLoading ? null : startCooking,
                      child: isLoading
                          ? const CircularProgressIndicator()
                          : const Text("Start Cooking 🍳"),
                    ),
                  ],
                ),
              );
            },
          ),

          // BACK BUTTON
          Positioned(
            top: 40,
            left: 10,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}