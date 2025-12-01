import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/model/person.dart';
import '../../../data/model/anniversary.dart';
import '../../../data/model/preference.dart';
import '../../../data/repository/person_repository.dart';
import '../../../service/image_service.dart';

class RegisterController extends GetxController {
  final PersonRepository _personRepository = Get.find<PersonRepository>();
  final ImageService _imageService = Get.find<ImageService>();

  final nameController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final addressController = TextEditingController();
  final emailController = TextEditingController();
  final memoController = TextEditingController();
  final relationshipController = TextEditingController(); // Or use a selector

  final Rx<DateTime?> birthDate = Rx<DateTime?>(null);

  final RxString selectedRelationship = '친구'.obs;
  final List<String> relationships = ['가족', '친구', '직장', '고객', '기타'];

  final Rx<String?> profileImage = Rx<String?>(null);

  // Preferences
  final RxList<Preference> preferences = <Preference>[].obs;

  // Anniversaries
  final RxList<Anniversary> anniversaries = <Anniversary>[].obs;

  void pickImage() async {
    final path = await _imageService.pickImage();
    if (path != null) {
      profileImage.value = path;
    }
  }

  void setRelationship(String value) {
    selectedRelationship.value = value;
  }

  void addPreference(String category, String item, bool isLiked) {
    preferences.add(
      Preference(category: category, item: item, isLiked: isLiked),
    );
  }

  void removePreference(Preference pref) {
    preferences.remove(pref);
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

  void savePerson() async {
    if (nameController.text.isEmpty) {
      Get.snackbar('오류', '이름을 입력해주세요');
      return;
    }

    final newPerson = Person(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: nameController.text,
      relationship: selectedRelationship.value,
      birthDate: birthDate.value,
      phoneNumber: phoneNumberController.text,
      address: addressController.text,
      email: emailController.text,
      memo: memoController.text,
      profileImage: profileImage.value,
      anniversaries: anniversaries,
      preferences: preferences,
    );

    await _personRepository.addPerson(newPerson);
    Get.back();
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneNumberController.dispose();
    addressController.dispose();
    emailController.dispose();
    memoController.dispose();
    relationshipController.dispose();
    super.onClose();
  }
}
