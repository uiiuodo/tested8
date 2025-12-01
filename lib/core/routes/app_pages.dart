import 'package:get/get.dart';
import '../../ui/page/login/login_page.dart';
import '../../ui/page/main/main_page.dart';
import '../../ui/page/detail/detail_page.dart';
import '../../ui/page/register/register_page.dart';
import '../../ui/page/notification/notification_page.dart';
import '../../ui/page/calendar/calendar_page.dart';

import '../../ui/page/intro/intro_page.dart';

class AppRoutes {
  static const INTRO = '/intro';
  static const LOGIN = '/login';
  static const MAIN = '/main';
  static const DETAIL = '/detail';
  static const REGISTER = '/register';
  static const NOTIFICATION = '/notification';
  static const CALENDAR = '/calendar';
}

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.INTRO, page: () => const IntroPage()),
    GetPage(name: AppRoutes.LOGIN, page: () => const LoginPage()),
    GetPage(name: AppRoutes.MAIN, page: () => const MainPage()),
    GetPage(name: AppRoutes.DETAIL, page: () => const DetailPage()),
    GetPage(name: AppRoutes.REGISTER, page: () => const RegisterPage()),
    GetPage(name: AppRoutes.NOTIFICATION, page: () => const NotificationPage()),
    GetPage(name: AppRoutes.CALENDAR, page: () => const CalendarPage()),
  ];
}
