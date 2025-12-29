import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:meet_dentist_app/constants/asset_constant.dart';
import 'package:meet_dentist_app/constants/sizes_constant.dart';
import 'package:meet_dentist_app/modules/login/controllers/login_controller.dart';
import 'package:meet_dentist_app/widgets/custom_outlined_button.dart';

class LoginPage extends StatelessWidget {
  static const routeName = '/login';
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController controller = Get.put(LoginController());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Row(
          children: [
            SizedBox(width: Sizes.s24),
            Image.asset(AssetConstant.logoHor, width: Sizes.s140),
          ],
        ),
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Positioned(
            top: -Sizes.s120,
            left: -Get.width / 2.5,
            child: Image.asset(AssetConstant.bgLogo, width: Get.width * 1.3),
          ),
          Positioned(
            bottom: -Sizes.s120,
            right: -Get.width / 2.5,
            child: Image.asset(AssetConstant.bgLogo, width: Get.width * 1.3),
          ),
          Positioned.fill(
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Sizes.s24,
                  vertical: Sizes.s36,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Your dentist,\njust one tap away!",
                      style: Get.textTheme.displayLarge!.copyWith(
                        fontSize: FontSizes.s36,
                      ),
                    ),
                    SizedBox(height: Sizes.s24),
                    Expanded(
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Positioned(
                            bottom: 0,
                            right: 0,
                            left: 0,
                            child: Image.asset(
                              AssetConstant.ilust,
                              fit: BoxFit.fitWidth,
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            left: 0,
                            child: Container(
                              height: Sizes.s80,
                              width: Get.width,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Get.theme.colorScheme.background
                                        .withOpacity(0),
                                    Get.theme.colorScheme.background
                                        .withOpacity(0.25),
                                    Get.theme.colorScheme.background
                                        .withOpacity(0.75),
                                    Get.theme.colorScheme.background,
                                    Get.theme.colorScheme.background,
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: Sizes.s16),
                    Text(
                      "Login to enjoy various features and conveniences",
                      style: Get.textTheme.titleSmall!.copyWith(
                        color: Get.theme.colorScheme.surface,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: Sizes.s24),
                    CustomOutlinedButton(
                      onPress: () => controller.onSignIn(),
                      text: "Login with Google",
                      icon: FontAwesomeIcons.google,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
