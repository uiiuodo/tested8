class Preference {
  final String category; // e.g., "Food", "Hobby"
  final String item; // e.g., "Sushi", "Hiking"
  final bool isLiked; // true = Like, false = Dislike

  Preference({
    required this.category,
    required this.item,
    required this.isLiked,
  });

  factory Preference.fromJson(Map<String, dynamic> json) {
    return Preference(
      category: json['category'],
      item: json['item'],
      isLiked: json['isLiked'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'category': category, 'item': item, 'isLiked': isLiked};
  }
}
