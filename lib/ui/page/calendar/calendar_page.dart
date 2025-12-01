import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'calendar_controller.dart';
import '../../../core/theme/app_theme.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CalendarController());

    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text(
            controller.targetPerson.value != null
                ? '${controller.targetPerson.value!.name}님의 캘린더'
                : '전체 캘린더',
          ),
        ),
        actions: [
          if (controller.targetPerson.value == null)
            IconButton(
              icon: const Icon(Icons.filter_list),
              onPressed: () {
                // Show filter dialog or bottom sheet
                _showFilterDialog(context, controller);
              },
            ),
        ],
      ),
      body: Column(
        children: [
          // Simplified Calendar View (GridView)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: () {
                    controller.focusedDay.value = DateTime(
                      controller.focusedDay.value.year,
                      controller.focusedDay.value.month - 1,
                    );
                  },
                ),
                Obx(
                  () => Text(
                    '${controller.focusedDay.value.year}.${controller.focusedDay.value.month.toString().padLeft(2, '0')}',
                    style: AppTextStyles.title,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () {
                    controller.focusedDay.value = DateTime(
                      controller.focusedDay.value.year,
                      controller.focusedDay.value.month + 1,
                    );
                  },
                ),
              ],
            ),
          ),
          // Days of week
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text('일', style: TextStyle(color: Colors.red)),
              Text('월'),
              Text('화'),
              Text('수'),
              Text('목'),
              Text('금'),
              Text('토', style: TextStyle(color: Colors.blue)),
            ],
          ),
          const SizedBox(height: 8),
          // Days Grid
          Expanded(
            child: Obx(() {
              final now = controller.focusedDay.value;
              final daysInMonth = DateUtils.getDaysInMonth(now.year, now.month);
              final firstDayOfMonth = DateTime(now.year, now.month, 1);
              final firstWeekday = firstDayOfMonth.weekday % 7;

              return GridView.builder(
                padding: const EdgeInsets.all(8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  childAspectRatio: 0.7, // Taller for events
                ),
                itemCount: daysInMonth + firstWeekday,
                itemBuilder: (context, index) {
                  if (index < firstWeekday) return const SizedBox();

                  final day = index - firstWeekday + 1;
                  final date = DateTime(now.year, now.month, day);
                  final events = controller.getEventsForDay(date);

                  return GestureDetector(
                    onTap: () {
                      // Show add schedule bottom sheet
                      if (controller.targetPerson.value != null) {
                        Get.snackbar('알림', '일정 추가 기능은 준비 중입니다');
                      }
                    },
                    child: Container(
                      margin: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade100),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(
                            '$day',
                            style: TextStyle(
                              color: date.weekday == 7
                                  ? Colors.red
                                  : date.weekday == 6
                                  ? Colors.blue
                                  : Colors.black,
                            ),
                          ),
                          const SizedBox(height: 4),
                          if (events.isNotEmpty)
                            Wrap(
                              spacing: 2,
                              runSpacing: 2,
                              alignment: WrapAlignment.center,
                              children: events.take(4).map((e) {
                                return Container(
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: e.type == 'birthday'
                                        ? Colors.pink
                                        : AppColors.lavender,
                                    shape: BoxShape.circle,
                                  ),
                                );
                              }).toList(),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
          // Event List for Selected Day (Optional, or just list all upcoming)
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Text(
                  controller.targetPerson.value != null ? '추가하기' : '다가오는 기념일',
                  style: AppTextStyles.title,
                ),
                const Spacer(),
                if (controller.targetPerson.value != null)
                  const Icon(Icons.add_circle, color: AppColors.lavender),
              ],
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.filteredAnniversaries.isEmpty) {
                return const Center(child: Text('일정이 없습니다.'));
              }
              return ListView.builder(
                itemCount: controller.filteredAnniversaries.length,
                itemBuilder: (context, index) {
                  final ann = controller.filteredAnniversaries[index];
                  return ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.lightPurple.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${ann.date.month}.${ann.date.day}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.lavender,
                        ),
                      ),
                    ),
                    title: Text(ann.name),
                    trailing: ann.type == 'birthday'
                        ? const Text('🎂')
                        : const Text('✨'),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog(BuildContext context, CalendarController controller) {
    Get.defaultDialog(
      title: '필터 선택',
      content: Obx(
        () => Column(
          children: controller.filters.map((filter) {
            return RadioListTile<String>(
              title: Text(filter),
              value: filter,
              groupValue: controller.selectedFilter.value,
              onChanged: (value) {
                if (value != null) {
                  controller.onFilterChanged(value);
                  Get.back();
                }
              },
              activeColor: AppColors.lavender,
            );
          }).toList(),
        ),
      ),
    );
  }
}
