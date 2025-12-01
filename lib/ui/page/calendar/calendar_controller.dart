import 'package:get/get.dart';
import '../../../data/model/person.dart';
import '../../../data/model/anniversary.dart';
import '../../../data/repository/person_repository.dart';

class CalendarController extends GetxController {
  final PersonRepository _personRepository = Get.find<PersonRepository>();

  final RxList<Person> people = <Person>[].obs;
  final RxList<Anniversary> allAnniversaries = <Anniversary>[].obs;
  final RxList<Anniversary> filteredAnniversaries = <Anniversary>[].obs;

  final Rx<DateTime> focusedDay = DateTime.now().obs;
  final Rx<Person?> targetPerson = Rx<Person?>(null); // For Personal Calendar
  final RxString selectedFilter = '전체'.obs;
  final List<String> filters = ['전체', '가족', '친구', '직장', '지인', '사용자 정의'];

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments is Person) {
      targetPerson.value = Get.arguments as Person;
    }
    fetchData();
  }

  void fetchData() async {
    var result = await _personRepository.getPeople();
    people.assignAll(result);
    applyFilter();
  }

  void onFilterChanged(String filter) {
    selectedFilter.value = filter;
    applyFilter();
  }

  void applyFilter() {
    List<Anniversary> temp = [];

    // If Personal Calendar Mode
    if (targetPerson.value != null) {
      // Only show this person's anniversaries
      // We need to find the fresh person data from the list to ensure updates
      final person = people.firstWhereOrNull(
        (p) => p.id == targetPerson.value!.id,
      );
      if (person != null) {
        temp.addAll(person.anniversaries);
      }
    } else {
      // Global Calendar Mode
      for (var p in people) {
        if (selectedFilter.value == '전체' ||
            p.relationship == selectedFilter.value) {
          temp.addAll(p.anniversaries);
        }
      }
    }

    // Sort by date (ignoring year for display, but here we just list them)
    // Ideally sort by upcoming
    filteredAnniversaries.assignAll(temp);
  }

  List<Anniversary> getEventsForDay(DateTime day) {
    return filteredAnniversaries.where((ann) {
      return ann.date.month == day.month && ann.date.day == day.day;
    }).toList();
  }
}
