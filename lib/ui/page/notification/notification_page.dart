import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'notification_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/model/person.dart';
import '../../../data/model/anniversary.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NotificationController());

    return Scaffold(
      appBar: AppBar(title: const Text('알림')),
      body: Obx(() {
        if (controller.notifications.isEmpty) {
          return const Center(child: Text('다가오는 일정이 없습니다.'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.notifications.length,
          itemBuilder: (context, index) {
            final item = controller.notifications[index];
            final Person person = item['person'];
            final Anniversary ann = item['anniversary'];
            final int daysLeft = item['daysLeft'];

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                onTap: () => controller.goToDetail(person),
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: AppColors.lightYellow,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    daysLeft == 0 ? 'D-Day' : 'D-$daysLeft',
                    style: const TextStyle(
                      color: AppColors.lavender,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                title: Text('${person.name} - ${ann.name}'),
                subtitle: Text(person.relationship),
                trailing: const Icon(Icons.chevron_right),
              ),
            );
          },
        );
      }),
    );
  }
}
