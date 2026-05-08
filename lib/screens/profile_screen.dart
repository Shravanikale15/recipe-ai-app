import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'diet_mode_screen.dart';
import 'preferences_screen.dart';
import 'favorites_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../services/diet_service.dart';
import '../services/recipe_progress_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final user =
        FirebaseAuth.instance.currentUser;

    /// USERNAME
    final username =
        user?.email
            ?.split("@")
            .first ??
            "User";

    /// SMART GENDER BASED AVATAR
    final lowerName =
    username.toLowerCase();

    final femaleKeywords = [
      "shrav",
      "priya",
      "pooja",
      "sneha",
      "sakshi",
      "riya",
      "neha",
      "kajal",
      "anu",
      "isha",
      "girl",
    ];

    bool isFemale = femaleKeywords.any(
          (word) =>
          lowerName.contains(word),
    );

    /// FEMALE AVATAR
    final femaleAvatar =
        "https://api.dicebear.com/7.x/adventurer/png?seed=$username"
        "&backgroundColor=b6e3f4,c0aede,d1d4f9"
        "&eyes=variant01,variant02,variant03"
        "&mouth=variant01,variant09";

    /// MALE AVATAR
    final maleAvatar =
        "https://api.dicebear.com/7.x/adventurer/png?seed=$username"
        "&backgroundColor=c0aede,b6e3f4,d1d4f9"
        "&hair=short01,short02,short03"
        "&mouth=variant05,variant06";

    final avatarUrl =
    isFemale
        ? femaleAvatar
        : maleAvatar;

    return Scaffold(
      backgroundColor:
      const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor:
        Colors.transparent,

        elevation: 0,

        foregroundColor:
        Colors.black,

        title: const Text(
          "My Profile",

          style: TextStyle(
            fontWeight:
            FontWeight.bold,

            fontSize: 30,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(18),

        child: Column(
          children: [

            /// PROFILE HEADER
            Container(
              width: double.infinity,

              padding:
              const EdgeInsets.all(28),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius:
                BorderRadius.circular(
                    34),

                boxShadow: [
                  BoxShadow(
                    color:
                    Colors.black
                        .withOpacity(
                        0.04),

                    blurRadius: 14,
                  ),
                ],
              ),

              child: Column(
                children: [

                  /// AVATAR
                  Container(
                    width: 130,
                    height: 130,

                    decoration:
                    BoxDecoration(
                      shape:
                      BoxShape.circle,

                      border: Border.all(
                        color:
                        Colors.green,
                        width: 4,
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: Colors
                              .green
                              .withOpacity(
                              0.2),

                          blurRadius:
                          16,
                        ),
                      ],
                    ),

                    child: ClipOval(
                      child: Image.network(

                        avatarUrl,

                        fit: BoxFit.cover,

                        loadingBuilder:
                            (
                            context,
                            child,
                            loadingProgress,
                            ) {

                          if (loadingProgress == null) {
                            return child;
                          }

                          return Container(
                            color: Colors.green.shade50,

                            child: const Center(
                              child:
                              CircularProgressIndicator(
                                color: Colors.green,
                              ),
                            ),
                          );
                        },

                        errorBuilder:
                            (
                            context,
                            error,
                            stackTrace,
                            ) {

                          return Container(
                            color: Colors.green.shade100,

                            child: const Icon(
                              Icons.person,
                              size: 60,
                              color: Colors.green,
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  const SizedBox(
                      height: 22),

                  Text(
                    username,

                    style:
                    const TextStyle(
                      fontSize: 30,

                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                      height: 12),

                  Container(
                    padding:
                    const EdgeInsets
                        .symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),

                    decoration:
                    BoxDecoration(
                      color: Colors
                          .green
                          .withOpacity(
                          0.1),

                      borderRadius:
                      BorderRadius
                          .circular(
                          20),
                    ),

                    child: const Text(
                      "Food Explorer 🍽️",

                      style: TextStyle(
                        color:
                        Colors.green,

                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// STATS
            Row(
              children: [

                /// FAVORITES
                Expanded(
                  child:
                  StreamBuilder<QuerySnapshot>(
                    stream:
                    FirebaseFirestore
                        .instance
                        .collection(
                        "users")
                        .doc(
                        FirebaseAuth
                            .instance
                            .currentUser!
                            .uid)
                        .collection(
                        "favorites")
                        .snapshots(),

                    builder:
                        (context, snapshot) {

                      final count =
                          snapshot.data
                              ?.docs
                              .length ??
                              0;

                      return GestureDetector(
                        onTap: () {

                          Navigator.push(
                            context,

                            MaterialPageRoute(
                              builder: (_) =>
                              const FavoritesScreen(),
                            ),
                          );
                        },

                        child: _statCard(
                          icon:
                          Icons.favorite,

                          title:
                          "Favorites",

                          value:
                          count.toString(),

                          color:
                          Colors.red,
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(width: 14),

                /// RECIPES TRIED
                Expanded(
                  child: StreamBuilder<int>(

                    stream:
                    RecipeProgressService()
                        .getCompletedCount(),

                    builder:
                        (context, snapshot) {

                      final tried =
                          snapshot.data ??
                              0;

                      return _statCard(
                        icon:
                        Icons.restaurant_menu,

                        title:
                        "Tried",

                        value:
                        tried.toString(),

                        color:
                        Colors.orange,
                      );
                    },
                  ),
                ),

                const SizedBox(width: 14),
              ],
            ),

            const SizedBox(height: 24),

            /// DIET
            /// DIET MODE
            GestureDetector(

              onTap: () {

                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (_) =>
                    const DietModeScreen(),
                  ),
                );
              },

              child: Container(
                width: double.infinity,

                padding:
                const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                  BorderRadius.circular(28),

                  boxShadow: [
                    BoxShadow(
                      color:
                      Colors.black.withOpacity(
                          0.04),

                      blurRadius: 12,
                    ),
                  ],
                ),

                child: Row(
                  children: [

                    Container(
                      width: 74,
                      height: 74,

                      decoration:
                      BoxDecoration(
                        color: Colors.green
                            .withOpacity(0.10),

                        borderRadius:
                        BorderRadius.circular(
                            22),
                      ),

                      child: const Center(
                        child: Text(
                          "🥗",

                          style: TextStyle(
                            fontSize: 34,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 20),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          const Text(
                            "Diet Mode",

                            style: TextStyle(
                              fontSize: 24,

                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            DietService.currentDiet ==
                                "Off"

                                ? "Currently Disabled"

                                : "${DietService.currentDiet} Active",

                            style: TextStyle(
                              color:
                              Colors.grey.shade600,

                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 14),

                          Container(
                            padding:
                            const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),

                            decoration:
                            BoxDecoration(
                              color: Colors.green,

                              borderRadius:
                              BorderRadius.circular(
                                  16),
                            ),

                            child: const Text(
                              "Switch Diet Mode",

                              style: TextStyle(
                                color: Colors.white,

                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 18),

            /// FOOD PERSONALITY
            _modernCard(
              color:
              Colors.deepPurple,

              emoji: "🔥",

              title:
              "Food Personality",

              subtitle:
              PreferencesScreen.selectedDiet ==
                  "Veg"

                  ? "Plant Based Explorer"

                  : "Protein Food Explorer",
            ),

            const SizedBox(height: 18),

            /// CUISINE
            _modernCard(
              color: Colors.blue,

              emoji: "🌍",

              title:
              "Favorite Cuisine",

              subtitle:
              "${PreferencesScreen.selectedCuisine} Lover",
            ),

            const SizedBox(height: 18),

            /// ALLERGIES
            Container(
              width: double.infinity,

              padding:
              const EdgeInsets.all(22),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius:
                BorderRadius.circular(
                    28),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black
                        .withOpacity(
                        0.04),

                    blurRadius: 12,
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,

                children: [

                  const Text(
                    "Allergy Shield",

                    style: TextStyle(
                      fontSize: 24,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                      height: 18),

                  Wrap(
                    spacing: 10,
                    runSpacing: 10,

                    children: [

                      ...PreferencesScreen
                          .selectedAllergies
                          .map(
                            (allergy) =>
                            _chip(allergy),
                      )
                          .toList(),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  String _calculateHealthScore() {

    int score = 60;

    /// VEG BONUS
    if (PreferencesScreen
        .selectedDiet ==
        "Veg") {

      score += 15;
    }

    /// ALLERGY AWARENESS
    score += PreferencesScreen
        .selectedAllergies
        .length * 5;

    /// DIET MODE BONUS
    if (DietService.currentDiet
        != "Off") {

      score += 10;
    }

    if (score > 100) {
      score = 100;
    }

    return "$score%";
  }

  Widget _modernCard({
    required Color color,
    required String emoji,
    required String title,
    required String subtitle,
  }) {

    return Container(
      width: double.infinity,

      padding:
      const EdgeInsets.all(22),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(28),

        boxShadow: [
          BoxShadow(
            color:
            Colors.black.withOpacity(
                0.04),

            blurRadius: 12,
          ),
        ],
      ),

      child: Row(
        children: [

          Container(
            width: 74,
            height: 74,

            decoration: BoxDecoration(
              color:
              color.withOpacity(0.10),

              borderRadius:
              BorderRadius.circular(
                  22),
            ),

            child: Center(
              child: Text(
                emoji,

                style:
                const TextStyle(
                  fontSize: 34,
                ),
              ),
            ),
          ),

          const SizedBox(width: 20),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,

              children: [

                Text(
                  title,

                  style:
                  const TextStyle(
                    fontSize: 22,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  subtitle,

                  style:
                  TextStyle(
                    color:
                    Colors.grey
                        .shade600,

                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String text) {

    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 12,
      ),

      decoration: BoxDecoration(
        color:
        Colors.orange.withOpacity(
            0.12),

        borderRadius:
        BorderRadius.circular(20),
      ),

      child: Text(
        text,

        style: const TextStyle(
          color: Colors.orange,
          fontWeight:
          FontWeight.w600,

          fontSize: 16,
        ),
      ),
    );
  }

  Widget _statCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {

    return Container(
      padding:
      const EdgeInsets.symmetric(
        vertical: 22,
      ),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(28),

        boxShadow: [
          BoxShadow(
            color:
            Colors.black.withOpacity(
                0.04),

            blurRadius: 12,
          ),
        ],
      ),

      child: Column(
        children: [

          CircleAvatar(
            radius: 26,

            backgroundColor:
            color.withOpacity(0.12),

            child: Icon(
              icon,
              color: color,
              size: 28,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            value,

            style:
            const TextStyle(
              fontSize: 24,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            title,

            style: TextStyle(
              color:
              Colors.grey.shade600,

              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}