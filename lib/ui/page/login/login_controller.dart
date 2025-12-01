import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../service/auth_service.dart';
import '../../../core/routes/app_pages.dart';

class LoginController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final RxBool isLoading = false.obs;

  void login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar('오류', '이메일과 비밀번호를 입력해주세요');
      return;
    }

    isLoading.value = true;
    try {
      await _authService.login(emailController.text, passwordController.text);
      Get.offAllNamed(AppRoutes.MAIN);
    } finally {
      isLoading.value = false;
    }
  }

  void skipLogin() {
    Get.offAllNamed(AppRoutes.MAIN);
  }

  void loginWithSocial(String provider) {
    Get.snackbar('알림', '$provider 로그인은 준비 중입니다');
  }

  void goToSignUp() {
    Get.snackbar('알림', '회원가입 기능은 준비 중입니다');
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
