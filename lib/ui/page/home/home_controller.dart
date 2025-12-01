import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/model/person.dart';
import '../../../data/repository/person_repository.dart';
import '../../../core/routes/app_pages.dart';

class HomeController extends GetxController {
  final PersonRepository _personRepository = Get.find<PersonRepository>();

  final RxList<Person> allPeople = <Person>[].obs;
  final RxBool isLoading = false.obs;

  // Multi-select Categories
  final RxList<String> selectedCategories = <String>[].obs; // 선택된 카테고리들
  final RxList<String> availableCategories = <String>[].obs; // 바텀시트에 보여줄 카테고리들

  final TextEditingController searchController = TextEditingController();
  final RxString searchQuery = ''.obs;

  // Reordering state
  final RxBool isReorderMode = false.obs;

  // ------ 필터가 적용된 최종 목록 ------
  List<Person> get filteredPersons {
    var result = allPeople.toList();

    // 1) 카테고리 필터 (다중 선택)
    if (selectedCategories.isNotEmpty) {
      result = result
          .where((p) => selectedCategories.contains(p.relationship))
          .toList();
    }

    // 2) 검색 필터
    if (searchQuery.value.isNotEmpty) {
      final q = searchQuery.value.toLowerCase();
      result = result.where((p) => p.name.toLowerCase().contains(q)).toList();
    }

    return result;
  }

  @override
  void onInit() {
    super.onInit();

    // ✅ repository 안에 저장된 카테고리들을 한 번 읽어와서 셋팅
    //   (stream 바인딩 X, 단순 복사)
    availableCategories.assignAll(_personRepository.categories);

    fetchPeople();
  }

  // ------ 데이터 로딩 ------
  void fetchPeople() async {
    isLoading.value = true;
    try {
      final result = await _personRepository.getPeople();
      allPeople.assignAll(result);
    } finally {
      isLoading.value = false;
    }
  }

  // ------ 검색 -------
  void onSearchChanged(String query) {
    searchQuery.value = query;
  }

  // ------ 카테고리 선택 로직 (다중 선택) ------
  void toggleCategorySelection(String category) {
    if (selectedCategories.contains(category)) {
      selectedCategories.remove(category);
    } else {
      selectedCategories.add(category);
    }
  }

  void clearCategorySelection() {
    selectedCategories.clear();
  }

  // ------- 카테고리 추가/수정/삭제 -------

  void addCategory(String category) async {
    // 새로 만드는 커스텀 카테고리용 기본 색상 (연보라계열)
    const int defaultCustomColor = 0xFFE6DAFF;

    await _personRepository.addCategory(category, defaultCustomColor);

    // repository 내용이 바뀌었으니, availableCategories도 다시 복사
    availableCategories.assignAll(_personRepository.categories);
  }

  void updateCategory(String oldName, String newName) {
    _personRepository.updateCategory(oldName, newName);

    // 선택된 카테고리 안에 있으면 이름 같이 교체
    if (selectedCategories.contains(oldName)) {
      selectedCategories.remove(oldName);
      selectedCategories.add(newName);
    }

    // ✅ 카테고리 목록 다시 복사
    availableCategories.assignAll(_personRepository.categories);

    // 사람 정보 안에 들어있는 relationship이 바뀌었을 수 있으니 리스트도 새로고침
    fetchPeople();
  }

  void deleteCategory(String category) {
    _personRepository.deleteCategory(category);

    // 선택된 카테고리에서도 제거
    selectedCategories.remove(category);

    // ✅ 카테고리 목록 새로고침
    availableCategories.assignAll(_personRepository.categories);
  }

  // ------ 순서 변경 모드 ------
  void toggleReorderMode() {
    // 전체 보기 + 검색어 없을 때만 순서 변경 허용
    if (selectedCategories.isNotEmpty || searchQuery.value.isNotEmpty) {
      Get.snackbar('알림', '전체 목록에서만 순서를 변경할 수 있습니다.');
      return;
    }
    isReorderMode.value = !isReorderMode.value;
  }

  void reorderPeople(int oldIndex, int newIndex) async {
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }

    final item = allPeople.removeAt(oldIndex);
    allPeople.insert(newIndex, item);

    await _personRepository.reorderPeople(oldIndex, newIndex);
  }

  // ------ 네비게이션 ------
  void goToRegister() async {
    await Get.toNamed(AppRoutes.REGISTER);
    fetchPeople(); // 돌아오면 새로고침
  }

  void goToDetail(Person person) async {
    await Get.toNamed(AppRoutes.DETAIL, arguments: person);
    fetchPeople(); // 돌아오면 새로고침
  }
}
