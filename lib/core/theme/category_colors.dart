import 'dart:ui';

Color getCategoryColor(String relationship) {
  switch (relationship) {
    case '가족':
      return const Color(0xFFCFCFEA); // 연보라
    case '친구':
      return const Color(0xFFB9F2DF); // 민트
    case '직장':
      return const Color(0xFFE3E6EC); // 연그레이
    case '지인':
      return const Color(0xFFFFF3BF); // 라이트 옐로우
    default:
      return const Color(0xFFE6DAFF); // 기본 라벤더 계열
  }
}
