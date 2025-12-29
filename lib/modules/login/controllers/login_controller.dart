import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:meet_dentist_app/helpers/dialog_helper.dart';
import 'package:meet_dentist_app/modules/index/views/index_page.dart';
import 'package:meet_dentist_app/modules/login/repositorys/login_repository.dart';
import 'package:meet_dentist_app/modules/profile/models/user_me_model.dart';
import 'package:meet_dentist_app/services/service_preferences.dart';

class LoginController extends GetxController {
  LoginRepository repository = LoginRepository();
  Future<void> onSignIn() async {
    final GoogleSignIn signIn = GoogleSignIn.instance;
    unawaited(
      signIn.initialize(
        serverClientId:
            "8390422234-nacm7ac50r122ns00q26btdf9baroo8h.apps.googleusercontent.com",
      ),
    );
    final GoogleSignInAccount googleUser = await signIn.authenticate();

    final GoogleSignInAuthentication googleAuth = googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.idToken,
      idToken: googleAuth.idToken,
    );
    DialogHelper.showLoading();

    User? user = (await FirebaseAuth.instance.signInWithCredential(
      credential,
    )).user;

    UserMeModel? resp = await repository.checkUserExits(user!.uid);

    if (resp != null) {
      try {
        await PreferenceService.setProfileMe(resp.toJson());
      } finally {
        Get.offAllNamed(IndexPage.routeName);
      }
    } else {
      UserMeModel? resp = await repository.registerUser({
        "name": user.displayName,
        "email": user.email,
        "photo": user.photoURL,
        "firebase_id": user.uid,
      });

      if (resp != null) {
        try {
          await PreferenceService.setProfileMe(resp.toJson());
        } finally {
          Get.offAllNamed(IndexPage.routeName);
        }
      }
    }
  }
}
