import 'package:flutter/material.dart';

class PreferencesScreen extends StatefulWidget {

  const PreferencesScreen(
      {super.key});

  /// GLOBAL PREFERENCES
  static String selectedDiet = "Veg";

  static String selectedCuisine =
      "Indian";

  static List<String> selectedAllergies =
  [
    "Peanuts",
    "Milk",
    "Eggs"
  ];

  @override
  State<PreferencesScreen>
  createState() =>
      _PreferencesScreenState();
}

class _PreferencesScreenState
    extends State<PreferencesScreen> {

  final List<String> allergies = [
    "Peanuts",
    "Milk",
    "Eggs",
    "Seafood",
    "Gluten",
  ];

  final List<String> cuisines = [
    "Indian",
    "Italian",
    "Chinese",
    "Mexican",
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor:
        Colors.white,

        foregroundColor:
        Colors.black,

        elevation: 0,

        title: const Text(
          "Food Preferences",

          style: TextStyle(
            fontWeight:
            FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(18),

        child: Column(
          children: [

            /// TOP BANNER
            Container(
              width: double.infinity,

              padding:
              const EdgeInsets.all(24),

              decoration: BoxDecoration(
                gradient:
                const LinearGradient(
                  colors: [
                    Color(0xFF66BB6A),
                    Color(0xFF43A047),
                  ],
                ),

                borderRadius:
                BorderRadius.circular(
                    30),
              ),

              child: const Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,

                children: [

                  Text(
                    "Customize Your Taste 🍽️",

                    style: TextStyle(
                      color:
                      Colors.white,

                      fontSize: 28,

                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Personalize recipes based on your diet and allergies.",

                    style: TextStyle(
                      color:
                      Colors.white70,

                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// DIET CARD
            _sectionCard(
              title:
              "Diet Preference",

              emoji: "🥗",

              child: Row(
                children: [

                  Expanded(
                    child:
                    _dietButton(
                      title: "Veg",
                    ),
                  ),

                  const SizedBox(
                      width: 14),

                  Expanded(
                    child:
                    _dietButton(
                      title:
                      "Non-Veg",
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            /// ALLERGIES
            _sectionCard(
              title: "Allergies",
              emoji: "⚠️",

              child: Wrap(
                spacing: 12,
                runSpacing: 12,

                children:
                allergies.map((item) {

                  final selected =
                  PreferencesScreen
                      .selectedAllergies
                      .contains(item);

                  return GestureDetector(
                    onTap: () {

                      setState(() {

                        if (selected) {

                          PreferencesScreen
                              .selectedAllergies
                              .remove(item);

                        } else {

                          PreferencesScreen
                              .selectedAllergies
                              .add(item);
                        }
                      });
                    },

                    child:
                    AnimatedContainer(
                      duration:
                      const Duration(
                          milliseconds:
                          250),

                      padding:
                      const EdgeInsets
                          .symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),

                      decoration:
                      BoxDecoration(
                        color: selected

                            ? Colors.red
                            .withOpacity(
                            0.12)

                            : Colors.grey
                            .shade100,

                        borderRadius:
                        BorderRadius
                            .circular(
                            18),

                        border:
                        Border.all(
                          color: selected

                              ? Colors.red

                              : Colors.grey
                              .shade300,
                        ),
                      ),

                      child: Text(
                        item,

                        style:
                        TextStyle(
                          fontWeight:
                          FontWeight
                              .w600,

                          color:
                          selected

                              ? Colors
                              .red

                              : Colors
                              .black,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 18),

            /// CUISINE
            _sectionCard(
              title:
              "Cuisine Preference",

              emoji: "🌍",

              child: Container(
                padding:
                const EdgeInsets
                    .symmetric(
                  horizontal: 16,
                ),

                decoration:
                BoxDecoration(
                  color:
                  Colors.grey
                      .shade100,

                  borderRadius:
                  BorderRadius
                      .circular(18),
                ),

                child:
                DropdownButtonHideUnderline(
                  child:
                  DropdownButton<
                      String>(
                    value:
                    PreferencesScreen
                        .selectedCuisine,

                    isExpanded: true,

                    items: cuisines
                        .map((item) {

                      return DropdownMenuItem(
                        value: item,

                        child:
                        Text(item),
                      );
                    }).toList(),

                    onChanged:
                        (value) {

                      setState(() {

                        PreferencesScreen
                            .selectedCuisine =
                        value!;
                      });
                    },
                  ),
                ),
              ),
            ),

            const SizedBox(height: 28),

            /// SAVE BUTTON
            SizedBox(
              width: double.infinity,
              height: 58,

              child: ElevatedButton(
                style:
                ElevatedButton
                    .styleFrom(
                  backgroundColor:
                  Colors.green,

                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius
                        .circular(
                        20),
                  ),
                ),

                onPressed: () {

                  ScaffoldMessenger.of(
                      context)
                      .showSnackBar(

                    const SnackBar(
                      content: Text(
                        "Preferences saved successfully ✅",
                      ),
                    ),
                  );
                },

                child: const Text(
                  "Save Preferences",

                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                    FontWeight.bold,

                    color:
                    Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _dietButton({
    required String title,
  }) {

    final selected =
        PreferencesScreen.selectedDiet
            == title;

    return GestureDetector(
      onTap: () {

        setState(() {

          PreferencesScreen
              .selectedDiet = title;
        });
      },

      child: AnimatedContainer(
        duration:
        const Duration(
            milliseconds: 250),

        padding:
        const EdgeInsets.symmetric(
          vertical: 18,
        ),

        decoration: BoxDecoration(
          color: selected

              ? Colors.green
              .withOpacity(0.15)

              : Colors.grey.shade100,

          borderRadius:
          BorderRadius.circular(18),

          border: Border.all(
            color: selected

                ? Colors.green

                : Colors.grey.shade300,
          ),
        ),

        child: Row(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            if (selected)

              const Padding(
                padding:
                EdgeInsets.only(
                    right: 8),

                child: Icon(
                  Icons.check,
                  color: Colors.green,
                ),
              ),

            Text(
              title,

              style: TextStyle(
                fontSize: 18,

                fontWeight:
                FontWeight.bold,

                color: selected

                    ? Colors.green

                    : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionCard({
    required String title,
    required String emoji,
    required Widget child,
  }) {

    return Container(
      width: double.infinity,

      padding:
      const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(28),

        boxShadow: [
          BoxShadow(
            color:
            Colors.black.withOpacity(
                0.04),

            blurRadius: 10,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Text(
            "$emoji $title",

            style: const TextStyle(
              fontSize: 22,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          child,
        ],
      ),
    );
  }
}