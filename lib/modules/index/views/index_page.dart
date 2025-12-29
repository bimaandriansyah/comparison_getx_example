import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:meet_dentist_app/modules/history/views/history_page.dart';
import 'package:meet_dentist_app/modules/home/views/home_page.dart';
import 'package:meet_dentist_app/modules/index/controllers/index_controller.dart';
import 'package:meet_dentist_app/modules/profile/views/profile_page.dart';

class IndexPage extends StatelessWidget {
  static const routeName = '/';
  const IndexPage({super.key});

  @override
  Widget build(BuildContext context) {
    final IndexController controller = Get.put(IndexController());
    return Scaffold(
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: (value) {
            controller.currentIndex.value = value;
          },
          unselectedItemColor: Get.theme.colorScheme.inverseSurface.withOpacity(
            0.5,
          ),
          backgroundColor: Get.theme.colorScheme.onBackground,

          items: [
            BottomNavigationBarItem(icon: Icon(IconlyBold.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(IconlyBold.time_square),
              label: 'History',
            ),
            BottomNavigationBarItem(
              icon: Icon(IconlyBold.profile),
              label: 'Profile',
            ),
          ],
        ),
      ),
      body: Obx(
        () => IndexedStack(
          index: controller.currentIndex.value,
          children: const [HomePage(), HistoryPage(), ProfilePage()],
        ),
      ),
    );
  }
}
