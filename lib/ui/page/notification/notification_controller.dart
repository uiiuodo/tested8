import 'package:get/get.dart';
import '../../../data/model/person.dart';
import '../../../data/model/anniversary.dart';
import '../../../data/repository/person_repository.dart';
import '../../../core/routes/app_pages.dart';

class NotificationController extends GetxController {
  final PersonRepository _personRepository = Get.find<PersonRepository>();

  final RxList<Map<String, dynamic>> notifications =
      <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  void fetchNotifications() async {
    var people = await _personRepository.getPeople();
    List<Map<String, dynamic>> temp = [];

    final now = DateTime.now();

    for (var person in people) {
      for (var ann in person.anniversaries) {
        // Check if within next 7 days
        final thisYearDate = DateTime(now.year, ann.date.month, ann.date.day);
        final diff = thisYearDate.difference(now).inDays;

        if (diff >= 0 && diff <= 7) {
          temp.add({'person': person, 'anniversary': ann, 'daysLeft': diff});
        }
      }
    }

    // Sort by days left
    temp.sort((a, b) => (a['daysLeft'] as int).compareTo(b['daysLeft'] as int));

    notifications.assignAll(temp);
  }

  void goToDetail(Person person) {
    Get.toNamed(AppRoutes.DETAIL, arguments: person);
  }
}
