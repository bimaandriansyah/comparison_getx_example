// ignore_for_file: prefer_const_constructors, camel_case_types, deprecated_member_use, file_names

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:meet_dentist_app/constants/colors_constant.dart';

class SnackbarHelper {
  static showError({required String description}) {
    if (!Get.isSnackbarOpen) {
      Get.showSnackbar(
        GetBar(
          message: "😢 $description",
          mainButton: GestureDetector(
            onTap: () {
              if (Get.isSnackbarOpen) Get.back();
            },
            child: Container(
              margin: EdgeInsets.only(right: 10),
              child: Icon(Icons.close, color: AppColors.whiteColor),
            ),
          ),
          isDismissible: true,
          snackStyle: SnackStyle.FLOATING,
          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          borderRadius: 4,
          duration: Duration(seconds: 4),
          backgroundColor: AppColors.dangerColor,
          snackPosition: SnackPosition.TOP,
        ),
      );
    }
  }

  static showSuccess({required String description}) {
    if (!Get.isSnackbarOpen) {
      Get.showSnackbar(
        GetBar(
          message: "👌 $description",
          mainButton: GestureDetector(
            onTap: () {
              if (Get.isSnackbarOpen) Get.back();
            },
            child: Container(
              margin: EdgeInsets.only(right: 10),
              child: Icon(Icons.close, color: AppColors.whiteColor),
            ),
          ),
          isDismissible: true,
          snackStyle: SnackStyle.FLOATING,
          duration: Duration(seconds: 4),
          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          borderRadius: 4,
          backgroundColor: AppColors.successColor,
          snackPosition: SnackPosition.TOP,
        ),
      );
    }
  }

  static showInfo({required String description}) {
    if (!Get.isSnackbarOpen) {
      Get.showSnackbar(
        GetBar(
          message: "ℹ️ $description",
          mainButton: GestureDetector(
            onTap: () {
              if (Get.isSnackbarOpen) Get.back();
            },
            child: Container(
              margin: EdgeInsets.only(right: 10),
              child: Icon(Icons.close, color: AppColors.whiteColor),
            ),
          ),
          isDismissible: true,
          snackStyle: SnackStyle.FLOATING,
          duration: Duration(seconds: 4),
          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          borderRadius: 4,
          backgroundColor: AppColors.infoColor,
          snackPosition: SnackPosition.TOP,
        ),
      );
    }
  }
}
