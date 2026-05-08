class Recipe {
  final int id;
  final String title;
  final String imageUrl;

  final List<String> usedIngredients;
  final List<String> missedIngredients;

  final List<String> steps;

  /// ❤️ Favorite status
  bool isFavorite;

  Recipe({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.usedIngredients,
    required this.missedIngredients,
    this.steps = const [],
    this.isFavorite = false,
  });

  /// API → MODEL
  factory Recipe.fromMap(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'],
      title: json['title'],
      imageUrl:
      json['imageUrl'] ??
          json['image'] ??
          '',

      usedIngredients: (json['usedIngredients'] as List? ?? [])
          .map((i) => i['name'].toString())
          .toList(),

      missedIngredients: (json['missedIngredients'] as List? ?? [])
          .map((i) => i['name'].toString())
          .toList(),

      steps: (json['steps'] as List? ?? [])
          .map((s) => s.toString())
          .toList(),

      isFavorite: json['isFavorite'] ?? false,
    );
  }

  /// MODEL → JSON
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'imageUrl': imageUrl,
      'usedIngredients': usedIngredients,
      'missedIngredients': missedIngredients,
      'steps': steps,
      'isFavorite': isFavorite,
    };
  }

  /// ALL INGREDIENTS
  List<String> get allIngredients => [
    ...usedIngredients,
    ...missedIngredients,
  ];
}