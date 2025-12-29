import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:meet_dentist_app/constants/sizes_constant.dart';
import 'package:meet_dentist_app/helpers/dialog_helper.dart';
import 'package:meet_dentist_app/modules/profile/controllers/profile_controller.dart';
import 'package:meet_dentist_app/widgets/custom_image_network.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.put(ProfileController());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Get.theme.colorScheme.background,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(Sizes.s1),
          child: Divider(height: Sizes.s1),
        ),
        title: Row(
          children: [
            SizedBox(width: Sizes.s16),
            Text('Profil', style: Get.textTheme.titleMedium),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: Sizes.s16,
          vertical: Sizes.s24,
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(Sizes.s40),
              child: CustomImageNetwork(
                path: controller.user.photoURL!,
                height: Sizes.s80,
                width: Sizes.s80,
              ),
            ),
            SizedBox(height: Sizes.s12),
            Text(
              controller.user.displayName ?? "",
              style: Get.textTheme.titleLarge,
            ),
            SizedBox(height: Sizes.s4),
            Text(controller.user.email ?? "", style: Get.textTheme.labelSmall),
            SizedBox(height: Sizes.s24),
            Container(
              width: Get.width,
              padding: EdgeInsets.all(Sizes.s12),
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.onBackground.withOpacity(0.5),
                borderRadius: BorderRadius.circular(Sizes.s12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("General", style: Get.textTheme.labelLarge),
                  SizedBox(height: Sizes.s6),
                  ItemMenu(
                    icon: IconlyBold.profile,
                    label: "Edit Profile",
                    onTap: () {},
                  ),
                  ItemMenu(
                    icon: IconlyBold.shield_done,
                    label: "Privacy Security",
                    onTap: () {},
                  ),
                  ItemMenu(
                    icon: IconlyBold.call,
                    label: "Contact Support",
                    onTap: () {},
                  ),
                ],
              ),
            ),
            SizedBox(height: Sizes.s16),
            Container(
              width: Get.width,
              padding: EdgeInsets.all(Sizes.s12),
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.onBackground.withOpacity(0.5),
                borderRadius: BorderRadius.circular(Sizes.s12),
              ),
              child: ItemMenu(
                icon: IconlyBold.logout,
                label: "Logout",
                onTap: () {
                  DialogHelper.showConfirmation(
                    allowLabel: "Cancel",
                    cancelLabel: "Logout",
                    title: "Logout",
                    desc: "Are you sure want to logout?",
                    onCancel: () {
                      Get.back();
                      controller.logout();
                    },
                    onAllow: () => Get.back(),
                  );
                },
                color: Get.theme.colorScheme.error,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ItemMenu extends StatelessWidget {
  const ItemMenu({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
    this.color,
  });

  final String label;
  final IconData icon;
  final Function() onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      onPressed: onTap,
      padding: EdgeInsets.zero,
      child: Container(
        color: Colors.transparent,
        padding: EdgeInsets.symmetric(vertical: Sizes.s8),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(Sizes.s8),
              decoration: BoxDecoration(
                color: color?.withOpacity(0.1) ?? Get.theme.colorScheme.outline,
                borderRadius: BorderRadius.circular(Sizes.s8),
              ),
              child: Icon(icon, color: color, size: Sizes.s16),
            ),
            SizedBox(width: Sizes.s12),
            Expanded(
              child: Text(
                label,
                style: Get.textTheme.labelMedium!.copyWith(color: color),
              ),
            ),
            SizedBox(width: Sizes.s12),
            Icon(IconlyLight.arrow_right_2, color: color),
          ],
        ),
      ),
    );
  }
}
