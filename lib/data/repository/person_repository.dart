import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/person.dart';
import '../model/anniversary.dart';
import '../model/preference.dart';

class PersonRepository extends GetxService {
  final RxList<Person> _people = <Person>[].obs;
  List<Person> get people => _people;

  final RxList<String> _categories = <String>[].obs;
  List<String> get categories => _categories;

  static const String _storageKey = 'people_data';
  static const String _categoryStorageKey = 'category_data';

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
      final List<dynamic> decoded = jsonDecode(categoriesJson);
      _categories.assignAll(decoded.cast<String>());
    } else {
      _categories.assignAll(['가족', '친구', '직장', '지인']);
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
    final String encoded = jsonEncode(_categories);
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
  Future<void> addCategory(String category) async {
    if (!_categories.contains(category)) {
      _categories.add(category);
      await _saveCategories();
    }
  }

  Future<void> updateCategory(String oldName, String newName) async {
    int index = _categories.indexOf(oldName);
    if (index != -1) {
      _categories[index] = newName;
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
    _categories.remove(category);
    await _saveCategories();
  }
}
