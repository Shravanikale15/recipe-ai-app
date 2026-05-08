import 'package:flutter/material.dart';
import '../models/recipe_model.dart';
import '../services/recipe_progress_service.dart';

class CookingModeScreen extends StatefulWidget {
  final Recipe recipe;

  const CookingModeScreen({super.key, required this.recipe});

  @override
  State<CookingModeScreen> createState() => _CookingModeScreenState();
}

class _CookingModeScreenState extends State<CookingModeScreen> {
  int currentStep = 0;

  void nextStep() {
    if (currentStep < widget.recipe.steps.length - 1) {
      setState(() => currentStep++);
    } else {
      // 🎉 Completed
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("🎉 Recipe Completed!"),
          content: const Text("You have finished all steps."),
          actions: [
            TextButton(
              onPressed: () async {
                RecipeProgressService()
                    .markRecipeCompleted(
                  widget.recipe.id,
                  widget.recipe.title,
                );

                if (!mounted) return;

                Navigator.pop(context);

                Navigator.pop(context);
              },
              child: const Text("Done"),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final recipe = widget.recipe;
    final steps = recipe.steps;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EF),
      appBar: AppBar(
        title: Text(recipe.title),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          // 🔥 IMAGE HEADER
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(20),
            ),
            child: recipe.imageUrl.isNotEmpty
                ? Image.network(
              recipe.imageUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            )
                : Container(height: 200, color: Colors.grey[300]),
          ),

          const SizedBox(height: 10),

          // 🔥 PROGRESS
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                LinearProgressIndicator(
                  value: (currentStep + 1) / steps.length,
                  color: Colors.orange,
                  backgroundColor: Colors.grey[300],
                  minHeight: 8,
                ),
                const SizedBox(height: 6),
                Text(
                  "Step ${currentStep + 1} of ${steps.length}",
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // 🔥 STEPS LIST
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: steps.length,
              itemBuilder: (context, index) {
                final step = steps[index];

                final isActive = index == currentStep;
                final isCompleted = index < currentStep;

                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isActive
                        ? Colors.orange.withOpacity(0.15)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: isActive
                        ? Border.all(color: Colors.orange, width: 1.5)
                        : null,
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      // 🔥 STEP NUMBER
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: isActive
                            ? Colors.orange
                            : isCompleted
                            ? Colors.green
                            : Colors.grey,
                        child: Text(
                          "${index + 1}",
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),

                      const SizedBox(width: 12),

                      // 🔥 TEXT
                      Expanded(
                        child: Text(
                          step,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: isActive
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: isCompleted
                                ? Colors.grey
                                : Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // 🔥 NEXT BUTTON
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: nextStep,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Text(
                currentStep == steps.length - 1
                    ? "Finish 🍽️"
                    : "Next Step ➡️",
              ),
            ),
          ),
        ],
      ),
    );
  }
}