import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/recipe_model.dart';
import '../services/favorite_service.dart';
import 'recipe_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        title: const Text("Favorites ❤️"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: user == null
          ? const Center(
        child: Text("Please login first"),
      )

          : StreamBuilder<List<Recipe>>(
        stream: FavoriteService().getFavorites(),

        builder: (context, snapshot) {

          /// LOADING
          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          /// EMPTY
          if (!snapshot.hasData ||
              snapshot.data!.isEmpty) {

            return Center(
              child: Column(
                mainAxisAlignment:
                MainAxisAlignment.center,

                children: [

                  Icon(
                    Icons.favorite_border,
                    size: 80,
                    color: Colors.grey.shade400,
                  ),

                  const SizedBox(height: 16),

                  Text(
                    "No favorite recipes yet",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Tap ❤️ on recipes to save them",
                    style: TextStyle(
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            );
          }

          final favorites = snapshot.data!;

          /// FAVORITES LIST
          return ListView.builder(
            padding: const EdgeInsets.all(14),
            itemCount: favorites.length,

            itemBuilder: (context, index) {

              final recipe = favorites[index];

              return GestureDetector(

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
                  const EdgeInsets.only(bottom: 16),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius:
                    BorderRadius.circular(22),

                    boxShadow: [
                      BoxShadow(
                        color:
                        Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),

                  child: Row(
                    children: [

                      /// IMAGE
                      ClipRRect(
                        borderRadius:
                        const BorderRadius.horizontal(
                          left: Radius.circular(22),
                        ),

                        child: recipe.imageUrl.isNotEmpty
                            ? Image.network(
                          recipe.imageUrl,
                          width: 120,
                          height: 120,
                          fit: BoxFit.cover,
                        )

                            : Container(
                          width: 120,
                          height: 120,
                          color: Colors.grey[300],

                          child: const Icon(
                            Icons.restaurant,
                            size: 40,
                          ),
                        ),
                      ),

                      /// CONTENT
                      Expanded(
                        child: Padding(
                          padding:
                          const EdgeInsets.all(14),

                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,

                            children: [

                              /// TITLE
                              Text(
                                recipe.title,

                                maxLines: 2,
                                overflow:
                                TextOverflow.ellipsis,

                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight:
                                  FontWeight.bold,
                                  height: 1.4,
                                ),
                              ),

                              const SizedBox(height: 10),

                              /// INGREDIENT COUNT
                              Row(
                                children: [

                                  const Icon(
                                    Icons.kitchen,
                                    size: 18,
                                    color: Colors.green,
                                  ),

                                  const SizedBox(width: 6),

                                  Text(
                                    "${recipe.allIngredients.length} ingredients",
                                    style: TextStyle(
                                      color:
                                      Colors.grey.shade700,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 12),

                              /// REMOVE BUTTON
                              Align(
                                alignment:
                                Alignment.centerRight,

                                child: GestureDetector(
                                  onTap: () async {

                                    await FavoriteService()
                                        .removeFavorite(
                                        recipe.id);

                                    ScaffoldMessenger.of(
                                        context)
                                        .showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                            "Removed from favorites"),
                                      ),
                                    );
                                  },

                                  child: Container(
                                    padding:
                                    const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),

                                    decoration: BoxDecoration(
                                      color:
                                      Colors.red.withOpacity(0.1),

                                      borderRadius:
                                      BorderRadius.circular(
                                          20),
                                    ),

                                    child: const Row(
                                      mainAxisSize:
                                      MainAxisSize.min,

                                      children: [

                                        Icon(
                                          Icons.favorite,
                                          color: Colors.red,
                                          size: 18,
                                        ),

                                        SizedBox(width: 4),

                                        Text(
                                          "Remove",
                                          style: TextStyle(
                                            color: Colors.red,
                                            fontWeight:
                                            FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}