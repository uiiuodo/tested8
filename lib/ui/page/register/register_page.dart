import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'register_controller.dart';
import '../../../core/theme/category_colors.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RegisterController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          '사람 등록',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: controller.savePerson,
            child: const Text(
              '저장',
              style: TextStyle(
                color: Color(0xFFA68CFF),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Inputs
                  _buildTextField(
                    controller: controller.nameController,
                    placeholder: '이름 (필수)',
                  ),
                  const SizedBox(height: 16),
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
                        () => _buildTextField(
                          controller: TextEditingController(
                            text: controller.birthDate.value != null
                                ? controller.birthDate.value!.toString().split(
                                    ' ',
                                  )[0]
                                : '',
                          ),
                          placeholder: '생년월일 (선택)',
                          suffixIcon: Icons.calendar_today_outlined,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: controller.phoneNumberController,
                    placeholder: '전화번호 (선택)',
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: controller.addressController,
                    placeholder: '주소 (선택)',
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: controller.emailController,
                    placeholder: '이메일 (선택)',
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: controller.memoController,
                    placeholder: '메모 (선택)',
                    maxLines: 4,
                    isMemo: true,
                  ),
                  const SizedBox(height: 40),

                  // 2. Relationship Tags (Wrap)
                  const Text(
                    '관계',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Obx(() {
                    return Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ...controller.relationships.map((rel) {
                          final isSelected =
                              controller.selectedRelationship.value == rel;
                          return GestureDetector(
                            onTap: () => controller.setRelationship(rel),
                            onLongPress: () => _showDeleteCategoryDialog(
                              context,
                              controller,
                              rel,
                            ),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFF9C88FF) // Selected Purple
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                border: isSelected
                                    ? null
                                    : Border.all(
                                        color: const Color(
                                          0xFFE2D9FF,
                                        ), // Light Purple Border
                                      ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: getCategoryColor(rel),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    rel,
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : const Color(0xFF424242),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                        // Add Tag Button
                        GestureDetector(
                          onTap: () =>
                              _showAddCategoryDialog(context, controller),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(
                                  0xFFE2D9FF,
                                ), // Light Purple Border
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Icon(
                                  Icons.add,
                                  size: 14,
                                  color: Color(0xFF8A8A8A),
                                ),
                                SizedBox(width: 4),
                                Text(
                                  '태그추가',
                                  style: TextStyle(
                                    color: Color(0xFF8A8A8A),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
                  const SizedBox(height: 40),

                  // 3. Anniversaries
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        '기념일',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      GestureDetector(
                        onTap: () =>
                            _showAddAnniversaryDialog(context, controller),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF6F6F6),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            '+ 기념일 추가',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFFA68CFF),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Obx(() {
                    if (controller.anniversaries.isEmpty) {
                      return const Text(
                        '등록된 기념일이 없습니다.',
                        style: TextStyle(
                          color: Color(0xFFB7B7B7),
                          fontSize: 14,
                        ),
                      );
                    }
                    return Column(
                      children: controller.anniversaries.map((ann) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFE2E2E2)),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.calendar_today,
                                size: 16,
                                color: Color(0xFFA68CFF),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${ann.name} : ${ann.date.toString().split(' ')[0]}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF424242),
                                ),
                              ),
                              const Spacer(),
                              GestureDetector(
                                onTap: () => controller.removeAnniversary(ann),
                                child: const Icon(
                                  Icons.delete_outline,
                                  size: 18,
                                  color: Color(0xFFB7B7B7),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    );
                  }),
                  const SizedBox(height: 40),

                  // 4. Preferences (Structured List)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '취향 기록',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        '예: 음식 - 와사비 (비선호), 취미 - 보드게임 (선호)',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF8A8A8A),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Obx(() {
                    if (controller.preferences.isEmpty) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Text(
                          '등록된 취향이 없습니다.',
                          style: TextStyle(
                            color: Color(0xFFB7B7B7),
                            fontSize: 14,
                          ),
                        ),
                      );
                    }
                    return Column(
                      children: controller.preferences.map((pref) {
                        final isLike = pref.type == 'like';
                        return Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFE2E2E2)),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  '${pref.category} · ${pref.name}',
                                  style: const TextStyle(
                                    fontSize: 15,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: isLike
                                      ? const Color(0xFFE6DAFF) // Light Purple
                                      : const Color(0xFFFFE1E1), // Light Red
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  isLike ? '선호' : '비선호',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: isLike
                                        ? const Color(0xFFA68CFF)
                                        : const Color(0xFFFF6B6B),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              GestureDetector(
                                onTap: () => controller.removePreference(pref),
                                child: const Icon(
                                  Icons.delete_outline,
                                  size: 18,
                                  color: Color(0xFFB7B7B7),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    );
                  }),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () =>
                          _showAddPreferenceDialog(context, controller),
                      icon: const Icon(Icons.add, size: 16),
                      label: const Text('취향 추가'),
                      style: TextButton.styleFrom(
                        foregroundColor: const Color(0xFFA68CFF),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
          // Bottom Button
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: controller.savePerson,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFA68CFF),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  '등록하기',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String placeholder,
    TextInputType? keyboardType,
    int maxLines = 1,
    IconData? suffixIcon,
    bool isMemo = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: const TextStyle(fontSize: 15, color: Colors.black),
      decoration: InputDecoration(
        hintText: placeholder,
        hintStyle: const TextStyle(color: Color(0xFFB7B7B7), fontSize: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: isMemo ? const Color(0xFFA68CFF) : const Color(0xFFE2E2E2),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFA68CFF)),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        suffixIcon: suffixIcon != null
            ? Icon(suffixIcon, color: const Color(0xFFB7B7B7))
            : null,
      ),
    );
  }

  void _showAddCategoryDialog(
    BuildContext context,
    RegisterController controller,
  ) {
    final textController = TextEditingController();
    int selectedColor = 0xFFCFCFEA; // Default color

    final List<int> colors = [
      0xFFCFCFEA, // Light Purple
      0xFFB9F2DF, // Mint
      0xFFE3E6EC, // Light Grey
      0xFFFFF3BF, // Light Yellow
      0xFFFFD1DC, // Pink
      0xFFD4F0F0, // Cyan
    ];

    Get.dialog(
      StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: const Text(
              '새 태그 추가',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: textController,
                  decoration: InputDecoration(
                    hintText: '새 관계 이름',
                    hintStyle: const TextStyle(color: Color(0xFFB7B7B7)),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE2E2E2)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFA68CFF)),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  '색상 선택',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: colors.map((color) {
                    final isSelected = selectedColor == color;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedColor = color;
                        });
                      },
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: Color(color),
                          shape: BoxShape.circle,
                          border: isSelected
                              ? Border.all(color: Colors.black, width: 2)
                              : null,
                        ),
                        child: isSelected
                            ? const Icon(
                                Icons.check,
                                size: 20,
                                color: Colors.black,
                              )
                            : null,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Get.back(),
                child: const Text('취소', style: TextStyle(color: Colors.grey)),
              ),
              TextButton(
                onPressed: () {
                  if (textController.text.isNotEmpty) {
                    controller.addCategory(textController.text, selectedColor);
                    Get.back();
                  }
                },
                child: const Text(
                  '추가',
                  style: TextStyle(
                    color: Color(0xFFA68CFF),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showDeleteCategoryDialog(
    BuildContext context,
    RegisterController controller,
    String category,
  ) {
    Get.dialog(
      AlertDialog(
        title: const Text('태그 삭제'),
        content: Text("'$category' 태그를 삭제하시겠습니까?"),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('취소', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              controller.deleteCategory(category);
              Get.back();
            },
            child: const Text('삭제', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showAddAnniversaryDialog(
    BuildContext context,
    RegisterController controller,
  ) {
    final nameController = TextEditingController();
    DateTime selectedDate = DateTime.now();

    Get.bottomSheet(
      StatefulBuilder(
        builder: (context, setState) {
          return Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '기념일 추가',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    hintText: '기념일 이름',
                    hintStyle: const TextStyle(color: Color(0xFFB7B7B7)),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE2E2E2)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFA68CFF)),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: selectedDate,
                      firstDate: DateTime(1900),
                      lastDate: DateTime(2100),
                    );
                    if (date != null) {
                      setState(() {
                        selectedDate = date;
                      });
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFE2E2E2)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.calendar_today,
                          color: Color(0xFFB7B7B7),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          selectedDate.toString().split(' ')[0],
                          style: const TextStyle(fontSize: 15),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (nameController.text.isNotEmpty) {
                        controller.addAnniversary(
                          nameController.text,
                          selectedDate,
                        );
                        Get.back();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFA68CFF),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      '저장',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
      isScrollControlled: true,
    );
  }

  void _showAddPreferenceDialog(
    BuildContext context,
    RegisterController controller,
  ) {
    final categoryController = TextEditingController();
    final nameController = TextEditingController();
    String selectedType = 'like'; // 'like' or 'dislike'

    Get.bottomSheet(
      StatefulBuilder(
        builder: (context, setState) {
          return Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      '취향 기록 추가',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Get.back(),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Category Input
                TextField(
                  controller: categoryController,
                  decoration: InputDecoration(
                    hintText: '분류 (예: 음식, 취미)',
                    hintStyle: const TextStyle(color: Color(0xFFB7B7B7)),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE2D9FF)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFF9C88FF)),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Name Input
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    hintText: '내용 (예: 와사비, 보드게임)',
                    hintStyle: const TextStyle(color: Color(0xFFB7B7B7)),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE2D9FF)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFF9C88FF)),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Type Selection
                const Text(
                  '종류',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    ChoiceChip(
                      label: const Text('선호'),
                      selected: selectedType == 'like',
                      selectedColor: const Color(0xFFE6DAFF),
                      onSelected: (_) {
                        setState(() {
                          selectedType = 'like';
                        });
                      },
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: const Text('비선호'),
                      selected: selectedType == 'dislike',
                      selectedColor: const Color(0xFFFFE1E1),
                      onSelected: (_) {
                        setState(() {
                          selectedType = 'dislike';
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF9C88FF),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {
                      if (categoryController.text.isNotEmpty &&
                          nameController.text.isNotEmpty) {
                        controller.addPreference(
                          categoryController.text,
                          nameController.text,
                          selectedType,
                        );
                        Get.back();
                      }
                    },
                    child: const Text(
                      '추가하기',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
      isScrollControlled: true,
    );
  }
}
