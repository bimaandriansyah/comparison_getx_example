import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:meet_dentist_app/modules/login/views/login_page.dart';

class ProfileController extends GetxController {
  User user = FirebaseAuth.instance.currentUser!;

  Future<void> logout() async {
    try {
      FirebaseAuth.instance.signOut();
    } catch (e) {
      print(e);
    } finally {
      Get.offNamed(LoginPage.routeName);
    }
  }
}
