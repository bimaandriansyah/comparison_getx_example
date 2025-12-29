import 'package:get/get.dart';
import 'package:meet_dentist_app/modules/detail_dentist/views/detail_dentist_page.dart';
import 'package:meet_dentist_app/modules/index/views/index_page.dart';
import 'package:meet_dentist_app/modules/login/views/login_page.dart';
import 'package:meet_dentist_app/modules/splash/views/splash_page.dart';

class AppRoutes {
  static final pages = [
    GetPage(name: SplashPage.routeName, page: () => SplashPage()),
    GetPage(name: LoginPage.routeName, page: () => LoginPage()),
    GetPage(name: IndexPage.routeName, page: () => IndexPage()),
    GetPage(
      name: DetailDentistPage.routeName,
      page: () => DetailDentistPage(id: Get.arguments),
    ),
  ];
}
