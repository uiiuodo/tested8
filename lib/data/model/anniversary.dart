class Anniversary {
  final String id;
  final String name; // e.g., "Birthday", "Wedding Anniversary"
  final DateTime date;
  final String type; // "birthday", "other"

  Anniversary({
    required this.id,
    required this.name,
    required this.date,
    required this.type,
  });

  // Factory for JSON serialization if needed later
  factory Anniversary.fromJson(Map<String, dynamic> json) {
    return Anniversary(
      id: json['id'],
      name: json['name'],
      date: DateTime.parse(json['date']),
      type: json['type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'date': date.toIso8601String(),
      'type': type,
    };
  }
}
