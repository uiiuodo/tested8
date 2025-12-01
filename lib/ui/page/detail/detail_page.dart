import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'detail_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../widgets/blob_avatar.dart';
import '../../../core/routes/app_pages.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DetailController());

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Get.back(),
        ),
        title: Obx(() => Text(controller.person.value.name)),
        actions: [
          IconButton(
            onPressed: () {
              // Edit functionality
              Get.snackbar('알림', '프로토타입에서는 수정 기능을 지원하지 않습니다');
            },
            icon: const Icon(Icons.edit_outlined),
          ),
        ],
      ),
      body: Obx(() {
        final person = controller.person.value;
        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile Section
                    Center(
                      child: Column(
                        children: [
                          BlobAvatar(imageUrl: person.profileImage, size: 100),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.lightPurple.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              person.relationship,
                              style: AppTextStyles.label.copyWith(
                                color: AppColors.lavender,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Info Section
                    _buildInfoRow(
                      Icons.cake_outlined,
                      person.birthDate?.toString().split(' ')[0] ?? '생년월일 미입력',
                    ),
                    _buildInfoRow(
                      Icons.phone_outlined,
                      person.phoneNumber ?? '전화번호 미입력',
                    ),
                    _buildInfoRow(
                      Icons.location_on_outlined,
                      person.address ?? '주소 미입력',
                    ),
                    _buildInfoRow(
                      Icons.email_outlined,
                      person.email ?? '이메일 미입력',
                    ),

                    const SizedBox(height: 32),
                    const Divider(height: 1, color: AppColors.lightGrey),
                    const SizedBox(height: 32),

                    // Anniversaries
                    const Text('기념일', style: AppTextStyles.title),
                    const SizedBox(height: 16),
                    if (person.anniversaries.isEmpty)
                      const Text('등록된 기념일이 없습니다.', style: AppTextStyles.label)
                    else
                      ...person.anniversaries.map(
                        (ann) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.event,
                                size: 16,
                                color: AppColors.lavender,
                              ),
                              const SizedBox(width: 8),
                              Text(ann.name, style: AppTextStyles.body),
                              const Spacer(),
                              Text(
                                ann.date.toString().split(' ')[0],
                                style: AppTextStyles.body.copyWith(
                                  color: AppColors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    const SizedBox(height: 32),

                    // Memo
                    const Text('메모', style: AppTextStyles.title),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.lightGrey,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        person.memo.isEmpty ? '메모가 없습니다.' : person.memo,
                        style: AppTextStyles.body,
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Preferences
                    const Text('취향', style: AppTextStyles.title),
                    const SizedBox(height: 16),
                    if (person.preferences.isEmpty)
                      const Text('등록된 취향이 없습니다.', style: AppTextStyles.label)
                    else
                      _buildPreferencesList(person),

                    const SizedBox(height: 80), // Bottom padding for FAB
                  ],
                ),
              ),
            ),

            // Bottom Button
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Navigate to Personal Calendar (reuse CalendarPage with filter?)
                    // For MVP, just show a snackbar or navigate to main calendar
                    Get.toNamed(AppRoutes.CALENDAR, arguments: person);
                  },
                  icon: const Icon(Icons.calendar_month),
                  label: const Text('개인 캘린더로 이동하기'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.lavender,
                    foregroundColor: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.grey),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: AppTextStyles.body.copyWith(fontSize: 16)),
          ),
        ],
      ),
    );
  }

  Widget _buildPreferencesList(person) {
    // Group preferences by category if possible, but for MVP just list them
    // The user requested expandable list.
    // Since our model is simple (category, item, isLiked), we can group by category.

    final Map<String, List<dynamic>> grouped = {};
    for (var pref in person.preferences) {
      if (!grouped.containsKey(pref.category)) {
        grouped[pref.category] = [];
      }
      grouped[pref.category]!.add(pref);
    }

    return Column(
      children: grouped.entries.map((entry) {
        return ExpansionTile(
          title: Text(
            entry.key,
            style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold),
          ),
          initiallyExpanded: true,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: entry.value.map<Widget>((pref) {
                  return Chip(
                    label: Text('${pref.isLiked ? '👍' : '👎'} ${pref.name}'),
                    backgroundColor: pref.isLiked
                        ? AppColors.lightYellow
                        : AppColors.lightGrey,
                    side: BorderSide.none,
                  );
                }).toList(),
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}
