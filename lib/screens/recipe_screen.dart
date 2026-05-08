import 'package:flutter/material.dart';
import '../models/recipe_model.dart';
import '../services/favorite_service.dart';
import '../services/diet_service.dart';
import 'recipe_detail_screen.dart';

class RecipeScreen extends StatefulWidget {
  final List<Recipe> recipes;

  const RecipeScreen({
    super.key,
    required this.recipes,
  });

  @override
  State<RecipeScreen> createState() =>
      _RecipeScreenState();
}

class _RecipeScreenState
    extends State<RecipeScreen> {

  final FavoriteService _favoriteService =
  FavoriteService();

  final Set<int> favoriteIds = {};

  @override
  void initState() {
    super.initState();

    _loadFavorites();
  }

  /// 🔥 LOAD FAVORITES FROM FIREBASE
  Future<void> _loadFavorites() async {

    for (var recipe in widget.recipes) {

      final isFav =
      await _favoriteService.isFavorite(recipe.id);

      if (isFav) {
        favoriteIds.add(recipe.id);
      }
    }

    setState(() {});
  }

  /// ❤️ TOGGLE FAVORITE
  Future<void> _toggleFavorite(
      Recipe recipe) async {

    final isFav =
    favoriteIds.contains(recipe.id);

    if (isFav) {

      await _favoriteService
          .removeFavorite(recipe.id);

      favoriteIds.remove(recipe.id);

    } else {

      await _favoriteService
          .addFavorite(recipe);

      favoriteIds.add(recipe.id);
    }

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 1),

        content: Text(
          isFav
              ? "Removed from favorites"
              : "Added to favorites ❤️",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFFF5F5F5),

      appBar: AppBar(
        title:
        const Text('Suggested Recipes'),

        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: widget.recipes.isEmpty

          ? const Center(
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Icon(
              Icons.no_meals,
              size: 64,
              color: Colors.grey,
            ),

            SizedBox(height: 16),

            Text(
              'No recipes found.\nTry adding more ingredients!',
              textAlign: TextAlign.center,

              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      )

          : ListView.builder(
        padding: const EdgeInsets.all(14),

        itemCount: widget.recipes.length,

        itemBuilder: (context, index) {

          final recipe =
          widget.recipes[index];

          final isFavorite =
          favoriteIds.contains(recipe.id);

          /// 🥗 DIET MATCH
          final match =
          DietService.getDietMatch(
              recipe.allIngredients);

          /// 🏷 BADGES
          final badges =
          DietService.getBadges(
              recipe.allIngredients);

          return InkWell(
            borderRadius:
            BorderRadius.circular(20),

            onTap: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      RecipeDetailScreen(
                        recipe: recipe,
                      ),
                ),
              );
            },

            child: Container(
              margin:
              const EdgeInsets.only(bottom: 18),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius:
                BorderRadius.circular(22),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black
                        .withOpacity(0.06),

                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  /// 🔥 IMAGE SECTION
                  Stack(
                    children: [

                      ClipRRect(
                        borderRadius:
                        const BorderRadius.vertical(
                          top: Radius.circular(22),
                        ),

                        child:
                        recipe.imageUrl.isNotEmpty

                            ? Image.network(
                          recipe.imageUrl,

                          width:
                          double.infinity,

                          height: 210,

                          fit: BoxFit.cover,

                          errorBuilder:
                              (_, __, ___) =>
                              _placeholderImage(),
                        )

                            : _placeholderImage(),
                      ),

                      /// ❤️ FAVORITE BUTTON
                      Positioned(
                        top: 12,
                        right: 12,

                        child: GestureDetector(

                          onTap: () =>
                              _toggleFavorite(
                                  recipe),

                          child: AnimatedContainer(
                            duration:
                            const Duration(
                                milliseconds:
                                250),

                            padding:
                            const EdgeInsets.all(
                                10),

                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,

                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black
                                      .withOpacity(
                                      0.1),

                                  blurRadius: 8,
                                )
                              ],
                            ),

                            child: Icon(
                              isFavorite

                                  ? Icons.favorite

                                  : Icons
                                  .favorite_border,

                              color: isFavorite
                                  ? Colors.red
                                  : Colors.grey,

                              size: 25,
                            ),
                          ),
                        ),
                      ),

                      /// 🍳 READY BADGE
                      if (recipe
                          .missedIngredients
                          .isEmpty)

                        Positioned(
                          left: 12,
                          bottom: 12,

                          child: Container(
                            padding:
                            const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),

                            decoration:
                            BoxDecoration(
                              color: Colors.green,

                              borderRadius:
                              BorderRadius.circular(
                                  25),
                            ),

                            child: const Text(
                              "Ready to Cook 🍳",

                              style: TextStyle(
                                color:
                                Colors.white,

                                fontWeight:
                                FontWeight.w600,

                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),

                  /// 📄 CONTENT
                  Padding(
                    padding:
                    const EdgeInsets.all(14),

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        /// TITLE
                        Text(
                          recipe.title,

                          style: const TextStyle(
                            fontSize: 18,

                            fontWeight:
                            FontWeight.bold,

                            height: 1.4,
                          ),
                        ),

                        const SizedBox(height: 12),

                        /// 🥗 DIET MATCH
                        if (DietService.isDietModeOn)

                          Container(
                            padding:
                            const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),

                            decoration: BoxDecoration(
                              color: Colors.green
                                  .withOpacity(0.1),

                              borderRadius:
                              BorderRadius.circular(18),
                            ),

                            child: Row(
                              children: [

                                const Icon(
                                  Icons.favorite,
                                  color: Colors.green,
                                  size: 18,
                                ),

                                const SizedBox(width: 8),

                                Expanded(
                                  child: Text(
                                    "${DietService.currentDiet} Match: $match%",

                                    style:
                                    const TextStyle(
                                      fontWeight:
                                      FontWeight.bold,

                                      color:
                                      Colors.green,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                        /// 🏷 BADGES
                        if (badges.isNotEmpty)

                          Padding(
                            padding:
                            const EdgeInsets.only(
                                top: 12),

                            child: Wrap(
                              spacing: 8,
                              runSpacing: 8,

                              children:
                              badges.map((badge) {

                                return Container(
                                  padding:
                                  const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 7,
                                  ),

                                  decoration:
                                  BoxDecoration(
                                    color: Colors
                                        .orange
                                        .withOpacity(
                                        0.12),

                                    borderRadius:
                                    BorderRadius.circular(
                                        20),
                                  ),

                                  child: Text(
                                    badge,

                                    style:
                                    const TextStyle(
                                      fontSize: 12,
                                      fontWeight:
                                      FontWeight.w600,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),

                        const SizedBox(height: 14),

                        /// HAVE
                        if (recipe
                            .usedIngredients
                            .isNotEmpty)

                          _ingredientRow(
                            icon:
                            Icons.check_circle,

                            color: Colors.green,

                            label: 'Have',

                            items: recipe
                                .usedIngredients,
                          ),

                        /// NEED
                        if (recipe
                            .missedIngredients
                            .isNotEmpty)

                          _ingredientRow(
                            icon:
                            Icons.error_outline,

                            color: Colors.red,

                            label: 'Need',

                            items: recipe
                                .missedIngredients,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// 🔹 PLACEHOLDER IMAGE
  Widget _placeholderImage() {

    return Container(
      height: 210,
      width: double.infinity,

      color: Colors.grey[200],

      child: const Icon(
        Icons.restaurant,
        size: 70,
        color: Colors.grey,
      ),
    );
  }

  /// 🔹 INGREDIENT ROW
  Widget _ingredientRow({
    required IconData icon,
    required Color color,
    required String label,
    required List<String> items,
  }) {

    return Padding(
      padding:
      const EdgeInsets.only(bottom: 6),

      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Icon(
            icon,
            color: color,
            size: 19,
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              "$label: ${items.join(', ')}",

              style: TextStyle(
                color: color,
                fontSize: 14,

                fontWeight:
                FontWeight.w500,

                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

}
