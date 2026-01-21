class Meal {
  final String id;
  final String name;
  // final String? instruction;
  final String? category;
  final String? thumb;

  Meal({
    required this.id,
    required this.name,
    // required this.instruction,
    required this.category,
    required this.thumb,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
        id: json['idCategory'],
        name: json['strCategory'],
        // instruction: json['instruction'],
        category: json['category'],
        thumb: json['strCategoryThumb']);
  }
}

class MealCategory {
  final String id;
  final String name;
  final String thumb;

  MealCategory({required this.id, required this.name, required this.thumb});

  factory MealCategory.fromJson(Map<String, dynamic> json) {
    return MealCategory(
        id: json['idCategory'],
        name: json['strCategory'],
        thumb: json['strCategoryThumb']);
  }
}
