import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:meet_dentist_app/constants/colors_constant.dart';
import 'package:meet_dentist_app/constants/sizes_constant.dart';
import 'package:meet_dentist_app/widgets/custom_primary_button.dart';

class DialogHelper {
  static showLoading() {
    if (Get.isSnackbarOpen) Get.back();
    if (Get.isDialogOpen!) Get.back();
    Get.dialog(
      Dialog(
        backgroundColor: AppColors.whiteColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: EdgeInsets.fromLTRB(0, 40, 0, 25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GetPlatform.isIOS
                  ? CupertinoActivityIndicator(
                      radius: 20,
                      color: AppColors.primaryColor,
                    )
                  : SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation(
                          AppColors.primaryColor,
                        ),
                      ),
                    ),
              SizedBox(height: 30),
              Text(
                "Mohon Tunggu...",
                style: Get.textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  static hideLoading() {
    if (Get.isDialogOpen!) Get.back();
  }

  static showLoadingSync() {
    if (Get.isSnackbarOpen) Get.back();
    if (Get.isDialogOpen!) Get.back();
    Get.dialog(
      Dialog(
        backgroundColor: AppColors.whiteColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: EdgeInsets.fromLTRB(0, 40, 0, 25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GetPlatform.isIOS
                  ? CupertinoActivityIndicator(
                      radius: 20,
                      color: AppColors.primaryColor,
                    )
                  : SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation(
                          AppColors.primaryColor,
                        ),
                      ),
                    ),
              SizedBox(height: 30),
              Text(
                "Mohon Tunggu...\nSedang Menyinkronkan Data",
                style: Get.textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  // static showNoInternet() {
  //   Get.dialog(
  //     WillPopScope(
  //       onWillPop: () async {
  //         return false;
  //       },
  //       child: Dialog(
  //         backgroundColor: AppColors.whiteColor,
  //         shape:
  //             RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
  //         child: Padding(
  //           padding: EdgeInsets.fromLTRB(24, 36, 24, 36),
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             crossAxisAlignment: CrossAxisAlignment.center,
  //             children: [
  //               Image.asset(
  //                 'assets/images/no_internet.png',
  //                 width: 200,
  //               ),
  //               SizedBox(height: 16),
  //               Text(
  //                 "Sepertinya Internet Kamu Terputus",
  //                 style: AppTextStyles.text20SemiBold,
  //                 textAlign: TextAlign.center,
  //               ),
  //               SizedBox(height: 12),
  //               Padding(
  //                 padding: const EdgeInsets.symmetric(horizontal: 16),
  //                 child: Text(
  //                   "Coba periksa koneksi internet data atau wifi kamu dulu ya!",
  //                   style: AppTextStyles.text14
  //                       .copyWith(color: AppColors.greySubColor),
  //                   textAlign: TextAlign.center,
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ),
  //     ),
  //     barrierDismissible: false,
  //   );
  // }

  // static showUpdate(Function() onClick) {
  //   Get.dialog(
  //     Dialog(
  //       backgroundColor: Colors.transparent,
  //       child: Stack(
  //         alignment: Alignment.center,
  //         children: [
  //           Column(
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               SizedBox(height: 40),
  //               Container(
  //                 decoration: BoxDecoration(
  //                   color: AppColors.whiteColor,
  //                   borderRadius: BorderRadius.circular(24),
  //                 ),
  //                 padding: EdgeInsets.fromLTRB(24, 36, 24, 36),
  //                 child: Column(
  //                   mainAxisSize: MainAxisSize.min,
  //                   crossAxisAlignment: CrossAxisAlignment.center,
  //                   children: [
  //                     SizedBox(height: 152),
  //                     Text(
  //                       "Waktunya Update !",
  //                       style: AppTextStyles.text20SemiBold
  //                           .copyWith(color: AppColors.blackColor),
  //                       textAlign: TextAlign.center,
  //                     ),
  //                     SizedBox(height: 12),
  //                     Text(
  //                       "Kami telah menambahkan beberapa fitur dan memperbaiki beberapa bugs untuk memberikan pengalaman pengguna yang sangat mulus.",
  //                       style: AppTextStyles.text14
  //                           .copyWith(color: AppColors.greySubColor),
  //                       textAlign: TextAlign.center,
  //                     ),
  //                     SizedBox(height: 16),
  //                     Row(
  //                       children: [
  //                         Expanded(
  //                           child: CustomElevatedButton(
  //                             borderRadius: BorderRadius.circular(12),
  //                             bgColor: AppColors.whiteColor,
  //                             fgColor: AppColors.primaryColor,
  //                             onPressed: () => Get.back(),
  //                             child: Text(
  //                               "Nanti",
  //                               style: AppTextStyles.text14SemiBold
  //                                   .copyWith(color: AppColors.primaryColor),
  //                             ),
  //                           ),
  //                         ),
  //                         SizedBox(width: 12),
  //                         Expanded(
  //                           child: CustomElevatedButton(
  //                             borderRadius: BorderRadius.circular(12),
  //                             bgColor: AppColors.primaryColor,
  //                             fgColor: AppColors.whiteColor,
  //                             onPressed: onClick,
  //                             child: Text(
  //                               "Update",
  //                               style: AppTextStyles.text14SemiBold
  //                                   .copyWith(color: AppColors.whiteColor),
  //                             ),
  //                           ),
  //                         ),
  //                       ],
  //                     )
  //                   ],
  //                 ),
  //               ),
  //             ],
  //           ),
  //           Positioned(
  //             top: 0,
  //             child: Image.asset(
  //               'assets/images/jump.png',
  //               height: 220,
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //     barrierDismissible: true,
  //   );
  // }

  // static showWarning(String desc) {
  //   Get.dialog(
  //     Dialog(
  //       backgroundColor: AppColors.blackColor,
  //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
  //       child: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           Padding(
  //             padding: const EdgeInsets.all(16),
  //             child: Column(
  //               children: [
  //                 Icon(
  //                   Icons.warning_rounded,
  //                   color: AppColors.warningColor,
  //                 ),
  //                 SizedBox(height: 6),
  //                 Text(
  //                   desc,
  //                   style: AppTextStyles.text14
  //                       .copyWith(color: AppColors.whiteColor),
  //                   textAlign: TextAlign.center,
  //                 ),
  //               ],
  //             ),
  //           ),
  //           Divider(indent: 0, height: 0),
  //           Row(
  //             children: [
  //               Expanded(
  //                 child: ElevatedButton(
  //                   onPressed: () {
  //                     Get.back();
  //                   },
  //                   child: Text("OK",
  //                       style: AppTextStyles.text16SemiBold
  //                           .copyWith(color: AppColors.dangerColor)),
  //                   style: ElevatedButton.styleFrom(
  //                     foregroundColor: Colors.transparent,
  //                     elevation: 0,
  //                     backgroundColor: AppColors.blackColor,
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           )
  //         ],
  //       ),
  //     ),
  //     barrierDismissible: false,
  //   );
  // }

  static showInfo({
    required title,
    required desc,
    IconData? icon,
    Widget? image,
  }) {
    Get.dialog(
      Dialog(
        backgroundColor: AppColors.whiteColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  if (image != null) ...[image, SizedBox(height: 12)],
                  if (icon != null) ...[
                    Icon(icon, color: AppColors.successColor, size: 36),
                    SizedBox(height: 12),
                  ],
                  Text(
                    title,
                    style: Get.textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 4),
                  Text(
                    desc,
                    style: Get.textTheme.labelMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Sizes.s16,
                vertical: Sizes.s12,
              ),
              child: CustomPrimaryButton(
                onPress: () => Get.back(),
                text: "Oke",
              ),
            ),
          ],
        ),
      ),
      barrierDismissible: false,
    );
  }

  static showConfirmation({
    required title,
    required desc,
    required onCancel,
    required onAllow,
    required cancelLabel,
    required allowLabel,
    IconData? icon,
    bool canBack = true,
  }) {
    Get.dialog(
      // ignore: deprecated_member_use
      WillPopScope(
        onWillPop: () async {
          return canBack;
        },
        child: Dialog(
          backgroundColor: AppColors.whiteColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    if (icon != null) ...[
                      Icon(
                        icon,
                        color: Get.theme.colorScheme.primary,
                        size: 36,
                      ),
                      SizedBox(height: 12),
                    ],
                    Text(
                      title,
                      style: Get.textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 4),
                    Text(
                      desc,
                      style: Get.textTheme.labelSmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              Divider(indent: 0, height: 0),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onCancel,
                      style: ElevatedButton.styleFrom(
                        foregroundColor: AppColors.whiteColor,
                        elevation: 0,
                        backgroundColor: AppColors.whiteColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        cancelLabel,
                        style: Get.textTheme.labelMedium!.copyWith(
                          color: Get.theme.colorScheme.error,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 46, child: VerticalDivider(width: 0)),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onAllow,
                      style: ElevatedButton.styleFrom(
                        foregroundColor: AppColors.whiteColor,
                        elevation: 0,
                        backgroundColor: AppColors.whiteColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        allowLabel,
                        style: Get.textTheme.labelMedium!.copyWith(
                          color: Get.theme.colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }
}
