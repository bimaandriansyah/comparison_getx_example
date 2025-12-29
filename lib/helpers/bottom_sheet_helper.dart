import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:meet_dentist_app/constants/sizes_constant.dart';

class BottomSheetHelper {
  static showBottomSheet({required Widget child}) {
    Get.bottomSheet(
      backgroundColor: Get.theme.colorScheme.onBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(Sizes.s24)),
      ),
      isScrollControlled: true,
      ignoreSafeArea: false,
      Container(
        constraints: BoxConstraints(maxHeight: Get.height * 0.9),
        width: Get.width,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: Sizes.s50,
              height: Sizes.s6,
              margin: EdgeInsets.symmetric(vertical: Sizes.s24),
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Flexible(child: child),
            SizedBox(height: Sizes.s48),
          ],
        ),
      ),
    );
  }
}
