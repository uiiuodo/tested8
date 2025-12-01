import 'package:get/get.dart';
import '../../data/repository/person_repository.dart';
import '../../service/auth_service.dart';
import '../../service/image_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthService());
    Get.put(ImageService());
    Get.put(PersonRepository());
  }
}
