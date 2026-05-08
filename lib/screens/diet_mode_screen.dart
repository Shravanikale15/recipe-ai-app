import 'package:flutter/material.dart';

import '../services/diet_service.dart';
import 'home_screen.dart';

class DietModeScreen extends StatefulWidget {
  const DietModeScreen({super.key});

  @override
  State<DietModeScreen> createState() =>
      _DietModeScreenState();
}

class _DietModeScreenState
    extends State<DietModeScreen> {

  String selectedDiet =
      DietService.currentDiet;

  final List<Map<String, dynamic>> diets = [

    {
      "title": "Off",
      "emoji": "❌",
      "desc": "Disable diet mode",
      "color": const Color(0xFF9E9E9E),
    },

    {
      "title": "Weight Loss",
      "emoji": "⚖️",
      "desc": "Low calorie healthy meals",
      "color": const Color(0xFF42A5F5),
    },

    {
      "title": "High Protein",
      "emoji": "💪",
      "desc": "Protein rich recipes",
      "color": const Color(0xFF66BB6A),
    },

    {
      "title": "Keto",
      "emoji": "🥑",
      "desc": "Low carb high fat meals",
      "color": const Color(0xFFFFB74D),
    },

    {
      "title": "Vegan",
      "emoji": "🌱",
      "desc": "Plant based recipes",
      "color": const Color(0xFF26A69A),
    },

    {
      "title": "Low Carb",
      "emoji": "🔥",
      "desc": "Reduced carb intake",
      "color": const Color(0xFFEF5350),
    },

    {
      "title": "Healthy Eating",
      "emoji": "🥗",
      "desc": "Balanced healthy meals",
      "color": const Color(0xFFAB47BC),
    },
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,

        title: const Text(
          "Smart Diet Mode 🥗",

          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            /// TOP CARD
            Container(
              width: double.infinity,

              padding:
              const EdgeInsets.all(24),

              decoration: BoxDecoration(
                borderRadius:
                BorderRadius.circular(30),

                gradient:
                const LinearGradient(
                  colors: [
                    Color(0xFF66BB6A),
                    Color(0xFF43A047),
                  ],
                ),
              ),

              child: const Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Text(
                    "Personalized Nutrition 🍽️",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Choose a smart health mode for personalized recipe recommendations.",

                    style: TextStyle(
                      color: Colors.white70,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Choose Your Diet Goal",

              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            /// GRID
            GridView.builder(
              shrinkWrap: true,

              physics:
              const NeverScrollableScrollPhysics(),

              itemCount: diets.length,

              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,

                childAspectRatio: 0.72,
              ),

              itemBuilder: (context, index) {

                final diet = diets[index];

                final isSelected =
                    selectedDiet ==
                        diet['title'];

                return GestureDetector(
                  onTap: () {

                    setState(() {
                      selectedDiet =
                      diet['title'];
                    });
                  },

                  child: AnimatedContainer(
                    duration:
                    const Duration(
                        milliseconds: 250),

                    padding:
                    const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      color: isSelected
                          ? diet['color']
                          : Colors.white,

                      borderRadius:
                      BorderRadius.circular(
                          28),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black
                              .withOpacity(0.05),

                          blurRadius: 10,
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        Text(
                          diet['emoji'],

                          style:
                          const TextStyle(
                            fontSize: 34,
                          ),
                        ),

                        const SizedBox(height: 16),

                        Text(
                          diet['title'],

                          style: TextStyle(
                            fontSize: 20,
                            fontWeight:
                            FontWeight.bold,

                            color: isSelected
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Expanded(
                          child: Text(
                            diet['desc'],

                            style: TextStyle(
                              fontSize: 14,
                              height: 1.4,

                              color: isSelected
                                  ? Colors.white70
                                  : Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 30),

            /// BUTTON
            SizedBox(
              width: double.infinity,
              height: 58,

              child: ElevatedButton(
                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  Colors.green,

                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(
                        20),
                  ),
                ),

                onPressed: () {

                  DietService.currentDiet =
                      selectedDiet;

                  ScaffoldMessenger.of(context)
                      .showSnackBar(

                    SnackBar(
                      content: Text(

                        selectedDiet == "Off"

                            ? "Diet mode disabled"

                            : "$selectedDiet mode activated 🥗",
                      ),
                    ),
                  );

                  Navigator.pushAndRemoveUntil(
                    context,

                    MaterialPageRoute(
                      builder: (_) =>
                      const HomeScreen(),
                    ),

                        (route) => false,
                  );
                },

                child: const Text(
                  "Activate Diet Mode",

                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                    FontWeight.bold,

                    color: Colors.white,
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
}