import 'package:flutter/material.dart';
import '../services/recipe_service.dart';
import 'recipe_screen.dart';

class IngredientScreen extends StatefulWidget {
  const IngredientScreen({super.key});

  @override
  State<IngredientScreen> createState() => _IngredientScreenState();
}

class _IngredientScreenState extends State<IngredientScreen> {
  final TextEditingController controller = TextEditingController();
  List<String> ingredients = [];
  bool _isLoading = false;
  final RecipeService _recipeService = RecipeService();

  // ➕ ADD INGREDIENT
  void addIngredient() {
    String input = controller.text.trim().toLowerCase();
    if (input.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Ingredient cannot be empty")),
      );
      return;
    }
    if (ingredients.contains(input)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Already added")),
      );
      return;
    }
    setState(() {
      ingredients.add(input);
      controller.clear();
    });
  }

  // ❌ REMOVE INGREDIENT
  void removeIngredient(String item) {
    setState(() => ingredients.remove(item));
  }

  // 🔍 FIND RECIPES
  Future<void> findRecipes() async {
    if (ingredients.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Add at least one ingredient!")),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final recipes =
      await _recipeService.findRecipesByIngredients(ingredients);
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => RecipeScreen(recipes: recipes),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text("What's in your kitchen?"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
      ),
      body: Column(
        children: [
          // Input row
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    onSubmitted: (_) => addIngredient(),
                    decoration: InputDecoration(
                      hintText: 'Enter ingredient (e.g. tomato)',
                      prefixIcon: const Icon(Icons.kitchen),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: addIngredient,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 16),
                  ),
                  child: const Text('Add'),
                ),
              ],
            ),
          ),

          // Ingredient chips
          Expanded(
            child: ingredients.isEmpty
                ? const Center(
              child: Text(
                'No ingredients added yet',
                style: TextStyle(color: Colors.grey),
              ),
            )
                : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ingredients
                    .map(
                      (item) => Chip(
                    label: Text(item),
                    backgroundColor: Colors.green.shade50,
                    deleteIconColor: Colors.red,
                    onDeleted: () => removeIngredient(item),
                  ),
                )
                    .toList(),
              ),
            ),
          ),

          // Find Recipes button
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _isLoading ? null : findRecipes,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                icon: _isLoading
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
                    : const Icon(Icons.search),
                label: Text(
                  _isLoading ? 'Searching...' : 'Find Recipes',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}