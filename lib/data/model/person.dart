import 'anniversary.dart';
import 'preference.dart';

class Person {
  final String id;
  final String name;
  final String relationship; // "Family", "Friend", "Work", "Customer", "Other"
  final String memo;
  final String? profileImage; // Path or URL
  final DateTime? birthDate;
  final String? phoneNumber;
  final String? address;
  final String? email;
  final List<Anniversary> anniversaries;
  final List<Preference> preferences;

  Person({
    required this.id,
    required this.name,
    required this.relationship,
    this.memo = '',
    this.profileImage,
    this.birthDate,
    this.phoneNumber,
    this.address,
    this.email,
    this.anniversaries = const [],
    this.preferences = const [],
  });

  factory Person.fromJson(Map<String, dynamic> json) {
    return Person(
      id: json['id'],
      name: json['name'],
      relationship: json['relationship'],
      memo: json['memo'] ?? '',
      profileImage: json['profileImage'],
      birthDate: json['birthDate'] != null
          ? DateTime.parse(json['birthDate'])
          : null,
      phoneNumber: json['phoneNumber'],
      address: json['address'],
      email: json['email'],
      anniversaries:
          (json['anniversaries'] as List<dynamic>?)
              ?.map((e) => Anniversary.fromJson(e))
              .toList() ??
          [],
      preferences:
          (json['preferences'] as List<dynamic>?)
              ?.map((e) => Preference.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'relationship': relationship,
      'memo': memo,
      'profileImage': profileImage,
      'birthDate': birthDate?.toIso8601String(),
      'phoneNumber': phoneNumber,
      'address': address,
      'email': email,
      'anniversaries': anniversaries.map((e) => e.toJson()).toList(),
      'preferences': preferences.map((e) => e.toJson()).toList(),
    };
  }

  // Helper to create a copy with updated fields
  Person copyWith({
    String? name,
    String? relationship,
    String? memo,
    String? profileImage,
    DateTime? birthDate,
    String? phoneNumber,
    String? address,
    String? email,
    List<Anniversary>? anniversaries,
    List<Preference>? preferences,
  }) {
    return Person(
      id: id,
      name: name ?? this.name,
      relationship: relationship ?? this.relationship,
      memo: memo ?? this.memo,
      profileImage: profileImage ?? this.profileImage,
      birthDate: birthDate ?? this.birthDate,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      email: email ?? this.email,
      anniversaries: anniversaries ?? this.anniversaries,
      preferences: preferences ?? this.preferences,
    );
  }
}
