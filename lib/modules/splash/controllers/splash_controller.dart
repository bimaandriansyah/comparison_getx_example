import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:meet_dentist_app/modules/index/views/index_page.dart';
import 'package:meet_dentist_app/modules/login/views/login_page.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    Future.delayed(const Duration(seconds: 3), () {
      User? user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        Get.offAllNamed(IndexPage.routeName);
      } else {
        Get.offAllNamed(LoginPage.routeName);
      }
    });
  }
}
