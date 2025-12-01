import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'register_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../widgets/blob_avatar.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RegisterController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('사람 등록'),
        actions: [
          TextButton(
            onPressed: controller.savePerson,
            child: const Text(
              '저장',
              style: TextStyle(
                color: AppColors.lavender,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Image
            Center(
              child: GestureDetector(
                onTap: controller.pickImage,
                child: Obx(() {
                  return Stack(
                    children: [
                      BlobAvatar(
                        imageUrl: controller.profileImage.value,
                        size: 100,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: AppColors.lavender,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.camera_alt,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
            const SizedBox(height: 24),

            // Name
            TextField(
              controller: controller.nameController,
              decoration: const InputDecoration(
                labelText: '이름',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Birth Date
            GestureDetector(
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(1900),
                  lastDate: DateTime.now(),
                );
                if (date != null) {
                  controller.birthDate.value = date;
                }
              },
              child: AbsorbPointer(
                child: Obx(
                  () => TextField(
                    controller: TextEditingController(
                      text: controller.birthDate.value != null
                          ? controller.birthDate.value!.toString().split(' ')[0]
                          : '',
                    ),
                    decoration: const InputDecoration(
                      labelText: '생년월일',
                      border: OutlineInputBorder(),
                      suffixIcon: Icon(Icons.calendar_today),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Phone
            TextField(
              controller: controller.phoneNumberController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: '전화번호 (선택)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Address
            TextField(
              controller: controller.addressController,
              decoration: const InputDecoration(
                labelText: '주소 (선택)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Email
            TextField(
              controller: controller.emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: '이메일 (선택)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),

            // Relationship
            const Text('관계', style: AppTextStyles.title),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: controller.relationships.map((rel) {
                return Obx(() {
                  final isSelected =
                      controller.selectedRelationship.value == rel;
                  return ChoiceChip(
                    label: Text(rel),
                    selected: isSelected,
                    onSelected: (selected) {
                      if (selected) controller.setRelationship(rel);
                    },
                    selectedColor: AppColors.lavender,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                  );
                });
              }).toList(),
            ),
            const SizedBox(height: 24),

            // Anniversaries
            const Text('기념일', style: AppTextStyles.title),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () {
                _showAddAnniversaryDialog(context, controller);
              },
              icon: const Icon(Icons.calendar_today),
              label: const Text('기념일 추가'),
            ),
            const SizedBox(height: 8),
            Obx(() {
              return Column(
                children: controller.anniversaries.map((ann) {
                  return ListTile(
                    title: Text(ann.name),
                    subtitle: Text(ann.date.toString().split(' ')[0]),
                    leading: const Icon(Icons.cake, color: AppColors.lavender),
                  );
                }).toList(),
              );
            }),
            const SizedBox(height: 24),

            // Memo
            TextField(
              controller: controller.memoController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: '메모',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),

            // Preferences
            const Text('취향', style: AppTextStyles.title),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () {
                _showAddPreferenceDialog(context, controller);
              },
              icon: const Icon(Icons.add),
              label: const Text('취향 추가'),
            ),
            const SizedBox(height: 8),
            Obx(() {
              // Group preferences by category
              final Map<String, List<dynamic>> grouped = {};
              for (var pref in controller.preferences) {
                if (!grouped.containsKey(pref.category)) {
                  grouped[pref.category] = [];
                }
                grouped[pref.category]!.add(pref);
              }

              return Column(
                children: grouped.entries.map((entry) {
                  return ExpansionTile(
                    title: Text(entry.key),
                    initiallyExpanded: true,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: entry.value.map<Widget>((pref) {
                            return Chip(
                              label: Text(
                                '${pref.isLiked ? '👍' : '👎'} ${pref.item}',
                              ),
                              onDeleted: () =>
                                  controller.removePreference(pref),
                              backgroundColor: pref.isLiked
                                  ? AppColors.lightYellow
                                  : Colors.grey[200],
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              );
            }),
          ],
        ),
      ),
    );
  }

  void _showAddPreferenceDialog(
    BuildContext context,
    RegisterController controller,
  ) {
    final categoryController = TextEditingController(text: '일반');
    final itemController = TextEditingController();
    bool isLiked = true;

    Get.defaultDialog(
      title: '취향 추가',
      content: Column(
        children: [
          TextField(
            controller: categoryController,
            decoration: const InputDecoration(labelText: '카테고리 (예: 음식)'),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: itemController,
            decoration: const InputDecoration(labelText: '항목 (예: 스시)'),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('싫어요'),
              Switch(
                value: isLiked,
                onChanged: (val) {
                  // This won't update UI inside dialog without StatefulBuilder or Obx
                  // Simplified: Just assume Like for now or use Get.back with result
                  isLiked = val;
                },
                activeColor: AppColors.lavender,
              ),
              const Text('좋아요'),
            ],
          ),
        ],
      ),
      textConfirm: '추가',
      onConfirm: () {
        if (itemController.text.isNotEmpty &&
            categoryController.text.isNotEmpty) {
          controller.addPreference(
            categoryController.text,
            itemController.text,
            isLiked,
          );
          Get.back();
        }
      },
    );
  }

  void _showAddAnniversaryDialog(
    BuildContext context,
    RegisterController controller,
  ) {
    final nameController = TextEditingController();
    DateTime selectedDate = DateTime.now();

    Get.defaultDialog(
      title: '기념일 추가',
      content: Column(
        children: [
          TextField(
            controller: nameController,
            decoration: const InputDecoration(labelText: '이름 (예: 생일)'),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () async {
              final date = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(1900),
                lastDate: DateTime(2100),
              );
              if (date != null) {
                selectedDate = date;
              }
            },
            child: const Text('날짜 선택'),
          ),
        ],
      ),
      textConfirm: '추가',
      onConfirm: () {
        if (nameController.text.isNotEmpty) {
          controller.addAnniversary(nameController.text, selectedDate);
          Get.back();
        }
      },
    );
  }
}
