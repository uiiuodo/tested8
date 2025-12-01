import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home_controller.dart';
import '../../widgets/person_card.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/category_colors.dart';
import '../../../core/routes/app_pages.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  // Search Bar
                  Expanded(
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.lightGrey,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: TextField(
                        controller: controller.searchController,
                        onChanged: controller.onSearchChanged,
                        decoration: const InputDecoration(
                          hintText: '검색',
                          prefixIcon: Icon(Icons.search, color: AppColors.grey),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 8),
                          isDense: true,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Notification Icon
                  Stack(
                    children: [
                      IconButton(
                        onPressed: () => Get.toNamed(AppRoutes.NOTIFICATION),
                        icon: const Icon(
                          Icons.notifications_none_rounded,
                          size: 28,
                          color: AppColors.black,
                        ),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      // Notification Dot (Mockup logic: always show for now or based on state)
                      Positioned(
                        right: 2,
                        top: 2,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: AppColors.lavender,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Filter & Legend Area
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Filter Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      // "All" Button
                      Obx(() {
                        final isAllSelected =
                            controller.selectedCategories.isEmpty;
                        return GestureDetector(
                          onTap: controller.clearCategorySelection,
                          child: Container(
                            height: 28,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: isAllSelected
                                  ? const Color(0xFFCFCFEA)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(16),
                              border: isAllSelected
                                  ? null
                                  : Border.all(color: const Color(0xFFDADADA)),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '전체',
                              style: TextStyle(
                                color: isAllSelected
                                    ? const Color(0xFF5B4FCF)
                                    : const Color(0xFF666666),
                                fontSize: 14,
                                fontWeight: isAllSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                        );
                      }),
                      const SizedBox(width: 8),
                      // "Select" Button
                      GestureDetector(
                        onTap: () =>
                            _showCategoryBottomSheet(context, controller),
                        child: Container(
                          height: 28,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: const Color(0xFFDADADA)),
                          ),
                          alignment: Alignment.center,
                          child: Row(
                            children: const [
                              Text(
                                '선택',
                                style: TextStyle(
                                  color: Color(0xFF666666),
                                  fontSize: 14,
                                ),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.keyboard_arrow_down,
                                size: 16,
                                color: Color(0xFF666666),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Summary Text & Legend
                  Obx(() {
                    final selected = controller.selectedCategories;
                    String summaryText = '';
                    if (selected.isNotEmpty) {
                      if (selected.length == 1) {
                        summaryText = '${selected[0]} 선택됨';
                      } else if (selected.length == 2) {
                        summaryText = '${selected[0]}, ${selected[1]} 선택됨';
                      } else {
                        summaryText =
                            '${selected[0]}, ${selected[1]} 외 ${selected.length - 2}건 선택됨';
                      }
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (summaryText.isNotEmpty)
                          GestureDetector(
                            onTap: () =>
                                _showCategoryBottomSheet(context, controller),
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text(
                                summaryText,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF999999),
                                ),
                              ),
                            ),
                          ),
                        // Legend
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Wrap(
                            spacing: 12,
                            runSpacing: 4,
                            children: controller.availableCategories.map((
                              category,
                            ) {
                              return Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: getCategoryColor(category),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    category,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF777777),
                                    ),
                                  ),
                                ],
                              );
                            }).toList(),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 4),
            // List
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (controller.filteredPersons.isEmpty) {
                  return const Center(child: Text('등록된 사람이 없습니다'));
                }

                if (controller.isReorderMode.value) {
                  return ReorderableListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: controller.filteredPersons.length,
                    itemBuilder: (context, index) {
                      final person = controller.filteredPersons[index];
                      return PersonCard(
                        key: ValueKey(person.id),
                        person: person,
                        onTap: () {}, // Disable tap in reorder mode
                        isReorderMode: true,
                        index: index,
                      );
                    },
                    onReorder: controller.reorderPeople,
                    buildDefaultDragHandles:
                        false, // Use custom handle in PersonCard
                  );
                } else {
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: controller.filteredPersons.length,
                    itemBuilder: (context, index) {
                      final person = controller.filteredPersons[index];
                      return PersonCard(
                        person: person,
                        onTap: () => controller.goToDetail(person),
                        onLongPress: controller.toggleReorderMode,
                        isReorderMode: false,
                      );
                    },
                  );
                }
              }),
            ),
            // Done Button (Reorder Mode)
            Obx(() {
              if (controller.isReorderMode.value) {
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: controller.toggleReorderMode,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.lavender,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      '정렬 완료',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            }),
          ],
        ),
      ),
      floatingActionButton: Obx(() {
        if (controller.isReorderMode.value) return const SizedBox.shrink();
        return FloatingActionButton(
          onPressed: controller.goToRegister,
          backgroundColor: AppColors.lavender,
          tooltip: '사람 추가',
          child: const Icon(Icons.add, color: AppColors.white),
        );
      }),
    );
  }

  void _showCategoryBottomSheet(
    BuildContext context,
    HomeController controller,
  ) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.only(
          top: 20,
          left: 20,
          right: 20,
          bottom: 40,
        ),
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
                  '카테고리 선택',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  onPressed: () {
                    // Add Category Dialog
                    _showAddCategoryDialog(context, controller);
                  },
                  icon: const Icon(
                    Icons.add_circle_outline,
                    color: AppColors.lavender,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Flexible(
              child: SingleChildScrollView(
                child: Obx(
                  () => Column(
                    children: controller.availableCategories.map((category) {
                      final isSelected = controller.selectedCategories.contains(
                        category,
                      );
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: [
                            // Checkbox
                            GestureDetector(
                              onTap: () =>
                                  controller.toggleCategorySelection(category),
                              child: Row(
                                children: [
                                  Icon(
                                    isSelected
                                        ? Icons.check_box
                                        : Icons.check_box_outline_blank,
                                    color: isSelected
                                        ? AppColors.lavender
                                        : AppColors.grey,
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    category,
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: isSelected
                                          ? AppColors.black
                                          : AppColors.grey,
                                      fontWeight: isSelected
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                            // Edit/Delete Buttons
                            IconButton(
                              onPressed: () => _showEditCategoryDialog(
                                context,
                                controller,
                                category,
                              ),
                              icon: const Icon(
                                Icons.edit,
                                size: 20,
                                color: AppColors.grey,
                              ),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                            ),
                            const SizedBox(width: 16),
                            IconButton(
                              onPressed: () => _showDeleteConfirmDialog(
                                context,
                                controller,
                                category,
                              ),
                              icon: const Icon(
                                Icons.delete_outline,
                                size: 20,
                                color: AppColors.grey,
                              ),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.back(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lavender,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  '적용',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void _showAddCategoryDialog(BuildContext context, HomeController controller) {
    final textController = TextEditingController();
    Get.dialog(
      AlertDialog(
        title: const Text('카테고리 추가'),
        content: TextField(
          controller: textController,
          decoration: const InputDecoration(hintText: '카테고리 이름'),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('취소', style: TextStyle(color: AppColors.grey)),
          ),
          TextButton(
            onPressed: () {
              if (textController.text.isNotEmpty) {
                controller.addCategory(textController.text);
                Get.back();
              }
            },
            child: const Text(
              '추가',
              style: TextStyle(color: AppColors.lavender),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditCategoryDialog(
    BuildContext context,
    HomeController controller,
    String oldName,
  ) {
    final textController = TextEditingController(text: oldName);
    Get.dialog(
      AlertDialog(
        title: const Text('카테고리 수정'),
        content: TextField(
          controller: textController,
          decoration: const InputDecoration(hintText: '카테고리 이름'),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('취소', style: TextStyle(color: AppColors.grey)),
          ),
          TextButton(
            onPressed: () {
              if (textController.text.isNotEmpty &&
                  textController.text != oldName) {
                controller.updateCategory(oldName, textController.text);
                Get.back();
              }
            },
            child: const Text(
              '수정',
              style: TextStyle(color: AppColors.lavender),
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmDialog(
    BuildContext context,
    HomeController controller,
    String category,
  ) {
    Get.dialog(
      AlertDialog(
        title: const Text('카테고리 삭제'),
        content: Text("'$category' 카테고리를 삭제하시겠습니까?"),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('취소', style: TextStyle(color: AppColors.grey)),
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
}
