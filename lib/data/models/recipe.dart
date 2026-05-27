class Recipe {
  final int id;
  final String title;
  final String imageUrl;

  Recipe({
    required this.id,
    required this.title,
    required this.imageUrl,
  });

  // Factory constructor to cleanly convert raw JSON maps into a Recipe Instance
  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'] as int,
      title: json['title'] as String,
      imageUrl: json['image'] ?? 'https://placeholder.pics/svg/300x200',
    );
  }
}