import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:recipe_recommender/screens/recipe_detail_screen.dart';
import 'diet_mode_screen.dart';
import '../models/pantry_item.dart';
import '../services/pantry_service.dart';
import '../services/recent_recipe_service.dart';
import 'login_screen.dart';
import 'pantry_screen.dart';
import 'ingredient_screen.dart';
import 'profile_screen.dart';
import 'preferences_screen.dart';
import 'favorites_screen.dart';
import '../services/diet_service.dart';
import '../services/recipe_service.dart';
import 'recipe_screen.dart';
import '../models/recipe_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {
  String recentRecipe =
      "No Recent";

  Recipe? recentRecipeObject;
  int totalRecipes = 0;

  List<Recipe> exploreRecipes = [];
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    loadRecentRecipe();
  }
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance
        .addPostFrameCallback((_) {

      loadRecipes();
    });

    loadRecentRecipe();
  }

  Future<void> loadRecipes() async {
    try {
      final recipes =
      await RecipeService()
          .getExploreRecipes();

      if (!mounted) return;

      if (recipes.isNotEmpty) {
        setState(() {
          exploreRecipes = recipes;

          totalRecipes =
              recipes.length;
        });
      }
    } catch (e) {
      debugPrint(
        "LOAD RECIPES ERROR: $e",
      );

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content:
          Text(e.toString()),
        ),
      );
    }
  }
  Future<void> loadRecentRecipe() async {

    final recipe =
    await RecentRecipeService
        .getRecentRecipe();
    if (recipe == null) return;

    if (!mounted) return;

    setState(() {

      recentRecipe =
          recipe.title;

      recentRecipeObject =
          recipe;
    });
  }

  @override
  Widget build(BuildContext context) {
    final uid =
        FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              /// ✅ TOP BAR UPDATED
              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

                children: [

                  /// PROFILE SECTION
                  Row(
                    children: [

                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                              const ProfileScreen(),
                            ),
                          );
                        },

                        child: Container(
                          padding:
                          const EdgeInsets.all(2),

                          decoration: BoxDecoration(
                            shape: BoxShape.circle,

                            border: Border.all(
                              color: Colors.green,
                              width: 2,
                            ),
                          ),

                          child: const CircleAvatar(
                            radius: 22,

                            backgroundColor:
                            Color(0xFFE8F5E9),

                            child: Icon(
                              Icons.person,
                              color: Colors.green,
                              size: 24,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 14),

                      const Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          SizedBox(height: 2),

                          Text(
                            "Recipe AI",

                            style: TextStyle(
                              fontSize: 24,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  /// RIGHT ACTIONS
                  Row(
                    children: [

                      /// 🔔 NOTIFICATION BUTTON
                      StreamBuilder<List<PantryItem>>(
                        stream:
                        PantryService()
                            .getPantryItems(),

                        builder:
                            (context, snapshot) {
                          final items =
                              snapshot.data ?? [];

                          /// Expiring in next 2 days
                          final expiringItems =
                          items.where((item) {
                            final daysLeft =
                                item.expiryDate
                                    .difference(
                                    DateTime.now())
                                    .inDays;

                            return daysLeft <= 2;
                          }).toList();

                          return Stack(
                            children: [

                              Container(
                                decoration:
                                BoxDecoration(
                                  color: Colors.white,

                                  borderRadius:
                                  BorderRadius
                                      .circular(16),

                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors
                                          .black
                                          .withOpacity(
                                          0.05),

                                      blurRadius: 10,
                                    ),
                                  ],
                                ),

                                child: IconButton(
                                  icon: const Icon(
                                    Icons
                                        .notifications_none,

                                    color:
                                    Colors.black,
                                  ),

                                  onPressed: () {
                                    showDialog(
                                      context:
                                      context,

                                      builder: (_) {
                                        return AlertDialog(
                                          shape:
                                          RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(
                                                24),
                                          ),

                                          title:
                                          const Text(
                                            "Pantry Alerts 🔔",
                                          ),

                                          content:
                                          expiringItems
                                              .isEmpty

                                              ? const Text(
                                            "No expiring items right now",
                                          )

                                              : SizedBox(
                                            width:
                                            double.maxFinite,

                                            child:
                                            ListView.builder(
                                              shrinkWrap:
                                              true,

                                              itemCount:
                                              expiringItems
                                                  .length,

                                              itemBuilder:
                                                  (context,
                                                  index) {
                                                final item =
                                                expiringItems[
                                                index];

                                                final daysLeft =
                                                    item
                                                        .expiryDate
                                                        .difference(
                                                        DateTime.now())
                                                        .inDays;

                                                return ListTile(
                                                  leading:
                                                  CircleAvatar(
                                                    backgroundColor:
                                                    daysLeft <=
                                                        1

                                                        ? Colors.red
                                                        .withOpacity(
                                                        0.15)

                                                        : Colors.orange
                                                        .withOpacity(
                                                        0.15),

                                                    child:
                                                    Icon(
                                                      Icons.warning,

                                                      color:
                                                      daysLeft <=
                                                          1

                                                          ? Colors.red

                                                          : Colors.orange,
                                                    ),
                                                  ),

                                                  title:
                                                  Text(
                                                      item.name),

                                                  subtitle:
                                                  Text(
                                                    daysLeft <=
                                                        0

                                                        ? "Expiring today"

                                                        : "Expires in $daysLeft day(s)",
                                                  ),
                                                );
                                              },
                                            ),
                                          ),

                                          actions: [

                                            TextButton(
                                              onPressed:
                                                  () {
                                                Navigator.pop(
                                                    context);
                                              },

                                              child:
                                              const Text(
                                                  "Close"),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                ),
                              ),

                              /// 🔴 BADGE
                              if (expiringItems
                                  .isNotEmpty)

                                Positioned(
                                  right: 8,
                                  top: 8,

                                  child: Container(
                                    padding:
                                    const EdgeInsets
                                        .all(6),

                                    decoration:
                                    const BoxDecoration(
                                      color: Colors.red,
                                      shape:
                                      BoxShape.circle,
                                    ),

                                    child: Text(
                                      expiringItems
                                          .length
                                          .toString(),

                                      style:
                                      const TextStyle(
                                        color:
                                        Colors.white,

                                        fontSize: 10,

                                        fontWeight:
                                        FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),

                      const SizedBox(width: 10),

                      /// LOGOUT BUTTON
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius:
                          BorderRadius.circular(
                              16),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.black
                                  .withOpacity(0.05),

                              blurRadius: 10,
                            ),
                          ],
                        ),

                        child: IconButton(
                          icon: const Icon(
                            Icons.logout,
                            color: Colors.red,
                          ),

                          onPressed: () async {
                            await FirebaseAuth
                                .instance
                                .signOut();

                            if (!context.mounted) return;

                            Navigator.pushAndRemoveUntil(
                              context,

                              MaterialPageRoute(
                                builder: (_) =>
                                const LoginScreen(),
                              ),

                                  (route) => false,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 24),

              /// BANNER
              Container(
                width: double.infinity,

                padding:
                const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(28),

                  gradient:
                  const LinearGradient(
                    colors: [
                      Color(0xFF43A047),
                      Color(0xFF66BB6A),
                    ],

                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.green
                          .withOpacity(0.25),

                      blurRadius: 18,
                      offset: const Offset(0, 10),
                    )
                  ],
                ),

                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    const Text(
                      "Good Food,\nGood Mood 🍽️",

                      style: TextStyle(
                        fontSize: 30,
                        fontWeight:
                        FontWeight.bold,

                        color: Colors.white,
                        height: 1.2,
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      "Discover recipes based on ingredients you already have at home.",

                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              /// ✅ SMART LIVE CARDS
              StreamBuilder<List<PantryItem>>(
                stream: PantryService().getPantryItems(),

                builder: (context, pantrySnapshot) {

                  final pantryItems =
                      pantrySnapshot.data ?? [];

                  /// ⏰ EXPIRING ITEMS
                  final expiringItems =
                  pantryItems.where((item) {

                    final daysLeft =
                        item.expiryDate
                            .difference(DateTime.now())
                            .inDays;

                    return daysLeft <= 3;

                  }).toList();

                  return Row(
                    children: [

                      /// 📚 TOTAL RECIPES
                      Expanded(
                        child: GestureDetector(
                          onTap: () async {

                            if (exploreRecipes.isEmpty) {

                              await loadRecipes();
                            }

                            if (!context.mounted) return;

                            if (exploreRecipes.isEmpty) {

                              ScaffoldMessenger.of(context)
                                  .showSnackBar(

                                const SnackBar(
                                  content: Text(
                                    "Recipes are still loading...",
                                  ),
                                ),
                              );

                              return;
                            }

                            Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (_) =>
                                    RecipeScreen(
                                      recipes:
                                      exploreRecipes,
                                    ),
                              ),
                            );
                          },

                          child: _smartInfoCard(
                            icon: Icons.menu_book,
                            iconColor: Colors.green,
                            title: "Recipes",
                            value:
                            totalRecipes.toString(),
                            subtitle:
                            "Explore all",
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      /// ⏰ EXPIRING
                      Expanded(
                        child: GestureDetector(
                          onTap: () {

                            Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (_) =>
                                const PantryScreen(),
                              ),
                            );
                          },

                          child: _smartInfoCard(
                            icon:
                            Icons.access_time,

                            iconColor:
                            Colors.orange,

                            title: "Expiring",

                            value:
                            expiringItems.length
                                .toString(),

                            subtitle:
                            "Pantry alerts",
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      /// 🕒 RECENT RECIPE
                      Expanded(
                        child: GestureDetector(

                          onTap: () async {

                            if (recentRecipeObject == null) {
                              return;
                            }

                            await Navigator.push(

                              context,

                              MaterialPageRoute(
                                builder: (_) =>
                                    RecipeDetailScreen(
                                      recipe:
                                      recentRecipeObject!,
                                    ),
                              ),
                            );
                            loadRecentRecipe();
                          },

                          child: _smartInfoCard(

                            icon: Icons.history,
                            iconColor: Colors.red,

                            title: "Recent",

                            value:
                            recentRecipeObject == null

                                ? "No Recent"

                                : recentRecipeObject!
                                .title.length > 10

                                ? "${recentRecipeObject!.title.substring(0, 10)}..."

                                : recentRecipeObject!.title,

                            subtitle: "Last viewed",
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 30),

              const Text(
                "Explore Features",

                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),

              /// FEATURE GRID
              GridView.count(
                shrinkWrap: true,

                physics:
                const NeverScrollableScrollPhysics(),

                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,

                childAspectRatio: 0.80,

                children: [

                  _featureCard(
                    icon: Icons.kitchen,
                    title: "Ingredients",
                    subtitle:
                    "Find recipes using your ingredients",

                    color: Colors.green,

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                          const IngredientScreen(),
                        ),
                      );
                    },
                  ),

                  _featureCard(
                    icon: Icons.tune,
                    title: "Preferences",
                    subtitle:
                    "Customize food choices",

                    color: Colors.orange,

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                          const PreferencesScreen(),
                        ),
                      );
                    },
                  ),

                  _featureCard(
                    icon: Icons.inventory_2,
                    title: "Smart Pantry",
                    subtitle:
                    "Track expiry & freshness",

                    color: Colors.teal,

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                          const PantryScreen(),
                        ),
                      );
                    },
                  ),
                  _featureCard(
                    icon: Icons.restaurant_menu,
                    title: "Diet Mode",
                    subtitle:
                    "Personalized healthy recipes",

                    color: Colors.purple,

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                          const DietModeScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _featureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius:
          BorderRadius.circular(26),

          boxShadow: [
            BoxShadow(
              color:
              Colors.black.withOpacity(0.06),

              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Container(
              padding:
              const EdgeInsets.all(14),

              decoration: BoxDecoration(
                color:
                color.withOpacity(0.12),

                borderRadius:
                BorderRadius.circular(18),
              ),

              child: Icon(
                icon,
                color: color,
                size: 32,
              ),
            ),

            const SizedBox(height: 18),

            Text(
              title,

              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Expanded(
              child: Text(
                subtitle,

                maxLines: 3,
                overflow:
                TextOverflow.ellipsis,

                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _smartInfoCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String value,
    required String subtitle,
  }) {
    return Container(
      height: 190,

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color:
            Colors.black.withOpacity(0.05),

            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          /// ICON
          Container(
            padding:
            const EdgeInsets.all(10),

            decoration: BoxDecoration(
              color:
              iconColor.withOpacity(0.12),

              borderRadius:
              BorderRadius.circular(16),
            ),

            child: Icon(
              icon,
              color: iconColor,
              size: 22,
            ),
          ),

          const Spacer(),

          /// VALUE
          Text(
            value,

            maxLines: 2,
            overflow: TextOverflow.ellipsis,

            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ),

          const SizedBox(height: 8),

          /// TITLE
          Text(
            title,

            maxLines: 2,

            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              height: 1.2,
            ),
          ),

          const SizedBox(height: 6),

          /// SUBTITLE
          Text(
            subtitle,

            maxLines: 2,
            overflow: TextOverflow.ellipsis,

            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 11,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}