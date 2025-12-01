import 'package:get/get.dart';

class AuthService extends GetxService {
  final RxBool isLoggedIn = false.obs;

  Future<void> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    isLoggedIn.value = true;
  }

  void logout() {
    isLoggedIn.value = false;
  }
}
