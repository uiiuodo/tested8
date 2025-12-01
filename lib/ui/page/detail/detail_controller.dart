import 'package:get/get.dart';
import '../../../data/model/person.dart';
import '../../../data/repository/person_repository.dart';

class DetailController extends GetxController {
  final PersonRepository _personRepository = Get.find<PersonRepository>();

  late Rx<Person> person;

  @override
  void onInit() {
    super.onInit();
    // Get person from arguments
    if (Get.arguments != null && Get.arguments is Person) {
      person = (Get.arguments as Person).obs;
    } else {
      // Handle error or redirect
      Get.back();
    }
  }

  void deletePerson() async {
    await _personRepository.deletePerson(person.value.id);
    Get.back();
  }
}
