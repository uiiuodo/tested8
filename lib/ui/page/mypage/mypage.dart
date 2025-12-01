import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class MyPage extends StatelessWidget {
  const MyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('마이페이지')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.person_outline,
              size: 80,
              color: AppColors.lavender,
            ),
            const SizedBox(height: 16),
            const Text('내 정보', style: AppTextStyles.title),
            const SizedBox(height: 8),
            Text(
              '준비 중입니다',
              style: AppTextStyles.body.copyWith(color: AppColors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
