import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'intro_controller.dart';
import '../../../core/theme/app_theme.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(IntroController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // Close Button (Top Right)
            Positioned(
              top: 16,
              right: 16,
              child: IconButton(
                onPressed: controller.goHome,
                icon: const Icon(Icons.close, size: 28, color: AppColors.grey),
              ),
            ),

            // Centered Text
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Text(
                  '누군가를 더 이해하고 싶다면\n그의 작은 순간들을 기억해 주세요.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.title.copyWith(
                    fontSize: 22,
                    height: 1.5,
                    color: AppColors.lavender,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            // Bottom Button
            Positioned(
              bottom: 32,
              left: 24,
              right: 24,
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: controller.goLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.lavender,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    '기록 시작하기',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
