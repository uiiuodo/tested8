import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/model/person.dart';
import '../../../data/model/anniversary.dart';
import '../../../data/model/preference.dart';
import '../../../data/repository/person_repository.dart';

class RegisterController extends GetxController {
  final PersonRepository _personRepository = Get.find<PersonRepository>();

  final nameController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final addressController = TextEditingController();
  final emailController = TextEditingController();
  final memoController = TextEditingController();

  final Rx<DateTime?> birthDate = Rx<DateTime?>(null);

  final RxList<String> relationships = <String>[].obs;
  final RxString selectedRelationship = ''.obs;

  // Preferences
  final RxList<Preference> preferences = <Preference>[].obs;

  // Anniversaries
  final RxList<Anniversary> anniversaries = <Anniversary>[].obs;

  String? editingPersonId;

  @override
  void onInit() {
    super.onInit();
    // Load categories from repository
    relationships.assignAll(_personRepository.categories);

    // Check for Edit Mode
    if (Get.arguments is Person) {
      final Person person = Get.arguments as Person;
      editingPersonId = person.id;
      nameController.text = person.name;
      phoneNumberController.text = person.phoneNumber ?? '';
      addressController.text = person.address ?? '';
      emailController.text = person.email ?? '';
      memoController.text = person.memo ?? '';
      birthDate.value = person.birthDate;
      selectedRelationship.value = person.relationship;
      anniversaries.assignAll(person.anniversaries);
      preferences.assignAll(person.preferences);
    }
  }

  void setRelationship(String value) {
    selectedRelationship.value = value;
  }

  // Category Management
  void addCategory(String category, int color) {
    _personRepository.addCategory(category, color);
    relationships.assignAll(_personRepository.categories);
    // Auto select the new category
    selectedRelationship.value = category;
  }

  void deleteCategory(String category) {
    _personRepository.deleteCategory(category);
    relationships.assignAll(_personRepository.categories);
    if (selectedRelationship.value == category) {
      selectedRelationship.value = '';
    }
  }

  void addPreference(String category, String name, String type) {
    // 취향 아이템 id 생성 (간단히 현재 시간 사용)
    final String id = DateTime.now().millisecondsSinceEpoch.toString();

    preferences.add(
      Preference(
        id: id,
        category: category,
        name: name,
        type: type, // 'like' or 'dislike'
      ),
    );
  }

  void removePreference(Preference preference) {
    preferences.remove(preference);
  }

  void addAnniversary(String name, DateTime date) {
    anniversaries.add(
      Anniversary(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        date: date,
        type: 'other',
      ),
    );
  }

  void removeAnniversary(Anniversary anniversary) {
    anniversaries.remove(anniversary);
  }

  void savePerson() async {
    if (nameController.text.isEmpty) {
      Get.snackbar('오류', '이름을 입력해주세요', backgroundColor: Colors.white);
      return;
    }

    if (selectedRelationship.value.isEmpty) {
      Get.snackbar('오류', '관계를 선택해주세요', backgroundColor: Colors.white);
      return;
    }

    final person = Person(
      id: editingPersonId ?? DateTime.now().millisecondsSinceEpoch.toString(),
      name: nameController.text,
      relationship: selectedRelationship.value,
      birthDate: birthDate.value,
      phoneNumber: phoneNumberController.text,
      address: addressController.text,
      email: emailController.text,
      memo: memoController.text,
      profileImage: null,
      anniversaries: anniversaries,
      preferences: preferences,
    );

    if (editingPersonId != null) {
      await _personRepository.updatePerson(person);
    } else {
      await _personRepository.addPerson(person);
    }
    Get.back();
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneNumberController.dispose();
    addressController.dispose();
    emailController.dispose();
    memoController.dispose();
    super.onClose();
  }
}
