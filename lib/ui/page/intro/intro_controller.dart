import 'package:get/get.dart';
import '../../../core/routes/app_pages.dart';

class IntroController extends GetxController {
  void goLogin() {
    Get.toNamed(AppRoutes.LOGIN);
  }

  void goHome() {
    Get.offAllNamed(AppRoutes.MAIN);
  }
}
