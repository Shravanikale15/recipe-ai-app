class DietService {

  /// CURRENT ACTIVE DIET
  static String currentDiet = "Off";

  /// CHECK IF ACTIVE
  static bool get isDietModeOn =>
      currentDiet != "Off";

  /// GET MATCH %
  static int getDietMatch(
      List<String> ingredients) {

    final lowerIngredients =
    ingredients
        .map((e) => e.toLowerCase())
        .toList();

    final all =
    lowerIngredients.join(" ");

    /// HIGH PROTEIN
    if (currentDiet ==
        "High Protein") {

      int score = 40;

      final proteinFoods = [
        "egg",
        "chicken",
        "paneer",
        "tofu",
        "milk",
        "cheese",
        "yogurt",
        "fish",
      ];

      for (var item in proteinFoods) {

        if (all.contains(item)) {
          score += 10;
        }
      }

      return score.clamp(0, 100);
    }

    /// WEIGHT LOSS
    if (currentDiet ==
        "Weight Loss") {

      int score = 35;

      final healthyFoods = [
        "salad",
        "spinach",
        "broccoli",
        "oats",
        "fruit",
        "grilled",
      ];

      for (var item in healthyFoods) {

        if (all.contains(item)) {
          score += 12;
        }
      }

      return score.clamp(0, 100);
    }

    /// VEGAN
    if (currentDiet ==
        "Vegan") {

      final nonVegan = [
        "egg",
        "chicken",
        "milk",
        "cheese",
        "fish",
        "meat",
      ];

      bool hasNonVegan =
      nonVegan.any(
            (item) => all.contains(item),
      );

      return hasNonVegan ? 25 : 92;
    }

    /// KETO
    if (currentDiet ==
        "Keto") {

      int score = 45;

      final ketoFoods = [
        "avocado",
        "egg",
        "cheese",
        "butter",
        "chicken",
        "fish",
      ];

      final highCarb = [
        "rice",
        "bread",
        "sugar",
        "pasta",
      ];

      for (var item in ketoFoods) {

        if (all.contains(item)) {
          score += 10;
        }
      }

      for (var item in highCarb) {

        if (all.contains(item)) {
          score -= 15;
        }
      }

      return score.clamp(0, 100);
    }

    /// LOW CARB
    if (currentDiet ==
        "Low Carb") {

      int score = 50;

      if (all.contains("rice")) {
        score -= 20;
      }

      if (all.contains("bread")) {
        score -= 20;
      }

      if (all.contains("salad")) {
        score += 10;
      }

      if (all.contains("egg")) {
        score += 10;
      }

      return score.clamp(0, 100);
    }

    /// HEALTHY EATING
    if (currentDiet ==
        "Healthy Eating") {

      int score = 55;

      final healthyFoods = [
        "salad",
        "vegetable",
        "fruit",
        "spinach",
        "grilled",
        "oats",
      ];

      final junkFoods = [
        "fried",
        "burger",
        "pizza",
        "cola",
      ];

      for (var item in healthyFoods) {

        if (all.contains(item)) {
          score += 8;
        }
      }

      for (var item in junkFoods) {

        if (all.contains(item)) {
          score -= 10;
        }
      }

      return score.clamp(0, 100);
    }

    return 0;
  }

  /// BADGES
  static List<String> getBadges(
      List<String> ingredients) {

    if (!isDietModeOn) {
      return [];
    }

    final lower =
    ingredients
        .join(" ")
        .toLowerCase();

    List<String> badges = [];

    if (lower.contains("egg") ||
        lower.contains("paneer") ||
        lower.contains("chicken")) {

      badges.add("💪 High Protein");
    }

    if (lower.contains("salad") ||
        lower.contains("spinach")) {

      badges.add("🥗 Healthy");
    }

    if (lower.contains("avocado")) {

      badges.add("🥑 Keto");
    }

    return badges;
  }
}