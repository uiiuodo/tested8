import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/person.dart';
import '../model/anniversary.dart';
import '../model/preference.dart';

class PersonRepository extends GetxService {
  final RxList<Person> _people = <Person>[].obs;
  List<Person> get people => _people;

  final RxMap<String, int> _categoryColors = <String, int>{}.obs;
  List<String> get categories => _categoryColors.keys.toList();

  static const String _storageKey = 'people_data';
  static const String _categoryStorageKey =
      'category_data_v2'; // Changed key for new format

  @override
  void onInit() {
    super.onInit();
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();

    // Load Categories
    final String? categoriesJson = prefs.getString(_categoryStorageKey);
    if (categoriesJson != null) {
      final Map<String, dynamic> decoded = jsonDecode(categoriesJson);
      _categoryColors.assignAll(decoded.map((k, v) => MapEntry(k, v as int)));
    } else {
      // Default categories with colors
      _categoryColors.assignAll({
        '가족': 0xFFCFCFEA, // Light Purple
        '친구': 0xFFB9F2DF, // Mint
        '직장': 0xFFE3E6EC, // Light Grey
        '지인': 0xFFFFF3BF, // Light Yellow
      });
      _saveCategories();
    }

    // Load People
    final String? peopleJson = prefs.getString(_storageKey);
    if (peopleJson != null) {
      final List<dynamic> decoded = jsonDecode(peopleJson);
      _people.assignAll(decoded.map((e) => Person.fromJson(e)).toList());
    } else {
      _initializeDummyData();
    }
  }

  Future<void> _savePeople() async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(_people.map((p) => p.toJson()).toList());
    await prefs.setString(_storageKey, encoded);
  }

  Future<void> _saveCategories() async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(_categoryColors);
    await prefs.setString(_categoryStorageKey, encoded);
  }

  void _initializeDummyData() {
    _people.addAll([
      Person(
        id: '1',
        name: '김민지',
        relationship: '친구',
        memo: '고등학교 친구',
        anniversaries: [
          Anniversary(
            id: 'a1',
            name: '생일',
            date: DateTime.now().add(const Duration(days: 2)), // D-2
            type: 'birthday',
          ),
        ],
      ),
      Person(id: '2', name: '이철수', relationship: '직장', memo: '팀 매니저'),
    ]);
    _savePeople();
  }

  Future<List<Person>> getPeople() async {
    return _people;
  }

  Future<void> addPerson(Person person) async {
    _people.add(person);
    await _savePeople();
  }

  Future<void> updatePerson(Person person) async {
    int index = _people.indexWhere((p) => p.id == person.id);
    if (index != -1) {
      _people[index] = person;
      await _savePeople();
    }
  }

  Future<void> deletePerson(String id) async {
    _people.removeWhere((p) => p.id == id);
    await _savePeople();
  }

  Future<void> reorderPeople(int oldIndex, int newIndex) async {
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }
    final Person item = _people.removeAt(oldIndex);
    _people.insert(newIndex, item);
    await _savePeople();
  }

  // Category Management
  Future<void> addCategory(String category, int colorValue) async {
    if (!_categoryColors.containsKey(category)) {
      _categoryColors[category] = colorValue;
      await _saveCategories();
    }
  }

  Future<void> updateCategory(String oldName, String newName) async {
    if (_categoryColors.containsKey(oldName)) {
      final int color = _categoryColors[oldName]!;
      _categoryColors.remove(oldName);
      _categoryColors[newName] = color;
      await _saveCategories();

      // Update all people who have this category
      bool peopleUpdated = false;
      for (int i = 0; i < _people.length; i++) {
        if (_people[i].relationship == oldName) {
          _people[i] = _people[i].copyWith(relationship: newName);
          peopleUpdated = true;
        }
      }
      if (peopleUpdated) {
        await _savePeople();
      }
    }
  }

  Future<void> deleteCategory(String category) async {
    _categoryColors.remove(category);
    await _saveCategories();
  }

  int getCategoryColor(String category) {
    return _categoryColors[category] ?? 0xFFE6DAFF;
  }
}
