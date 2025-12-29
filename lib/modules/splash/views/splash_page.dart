import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:meet_dentist_app/constants/asset_constant.dart';
import 'package:meet_dentist_app/modules/splash/controllers/splash_controller.dart';

class SplashPage extends StatelessWidget {
  static const routeName = '/splash';
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashController());
    return Scaffold(
      body: Center(
        child: Image.asset(AssetConstant.logo, width: Get.width / 2),
      ),
    );
  }
}
