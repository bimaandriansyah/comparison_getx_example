import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:meet_dentist_app/constants/asset_constant.dart';
import 'package:meet_dentist_app/constants/colors_constant.dart';
import 'package:meet_dentist_app/constants/sizes_constant.dart';
import 'package:meet_dentist_app/modules/detail_dentist/views/detail_dentist_page.dart';
import 'package:meet_dentist_app/modules/home/controllers/home_controller.dart';
import 'package:meet_dentist_app/modules/home/models/doctor_model.dart';
import 'package:meet_dentist_app/widgets/custom_image_network.dart';
import 'package:shimmer/shimmer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Get.theme.colorScheme.background,
        toolbarHeight: Sizes.s70,
        title: Row(
          children: [
            SizedBox(width: Sizes.s16),
            Image.asset(AssetConstant.logoHor, width: Sizes.s120),
          ],
        ),
        actions: [
          Center(
            child: Row(
              children: [
                Container(
                  height: Sizes.s40,
                  width: Sizes.s40,
                  decoration: BoxDecoration(
                    color: Get.theme.colorScheme.onBackground,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(IconlyLight.search),
                ),
                SizedBox(width: Sizes.s12),
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(Sizes.s40),
                  child: CustomImageNetwork(
                    path: controller.user.photoURL!,
                    height: Sizes.s40,
                    width: Sizes.s40,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: Sizes.s16),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(Sizes.s1),
          child: Divider(height: Sizes.s1),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(Sizes.s16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Dentist", style: Get.textTheme.headlineLarge),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: Sizes.s8,
                    vertical: Sizes.s6,
                  ),
                  decoration: BoxDecoration(
                    color: Get.theme.colorScheme.onBackground,
                    borderRadius: BorderRadius.circular(Sizes.s16),
                  ),
                  child: Row(
                    children: [
                      Text("All", style: Get.textTheme.bodyMedium),
                      SizedBox(width: Sizes.s2),
                      Icon(IconlyLight.arrow_down_2, size: Sizes.s16),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: Sizes.s16),
            Obx(
              () => controller.isLoading.value
                  ? ListView.separated(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return Shimmer.fromColors(
                          baseColor: AppColors.outlineColor,
                          highlightColor: Colors.white,
                          child: Container(
                            height: Sizes.s144,
                            width: Get.width,
                            decoration: BoxDecoration(
                              color: Get.theme.colorScheme.onBackground,
                              borderRadius: BorderRadius.circular(Sizes.s20),
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) =>
                          SizedBox(height: Sizes.s12),
                    )
                  : ListView.separated(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        var data = controller.doctorList[index];
                        return DoctorCard(data: data);
                      },
                      separatorBuilder: (context, index) =>
                          SizedBox(height: Sizes.s12),
                      itemCount: controller.doctorList.length,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class DoctorCard extends StatelessWidget {
  const DoctorCard({super.key, required this.data});

  final DoctorModel data;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed(DetailDentistPage.routeName, arguments: data.id),
      child: Container(
        padding: EdgeInsets.all(Sizes.s12),
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.onBackground,
          borderRadius: BorderRadius.circular(Sizes.s20),
        ),
        child: Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(Sizes.s12),
                child: CustomImageNetwork(
                  path: data.photo!,
                  height: Sizes.s120,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: Sizes.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: Sizes.s8,
                          vertical: Sizes.s2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.successColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(Sizes.s24),
                        ),
                        child: Text(
                          "Open",
                          style: Get.textTheme.bodyMedium!.copyWith(
                            color: AppColors.successColor,
                          ),
                        ),
                      ),
                      SizedBox(width: Sizes.s8),
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: Sizes.s2,
                          horizontal: Sizes.s8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.greyColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(Sizes.s24),
                        ),
                        child: Text(
                          "Full-Time",
                          style: Get.textTheme.bodyMedium!.copyWith(
                            color: AppColors.greyColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: Sizes.s12),
                  Text(data.name ?? "-", style: Get.textTheme.titleLarge),
                  SizedBox(height: Sizes.s8),
                  Text(
                    data.specialization?.join(", ") ?? "-",
                    style: Get.textTheme.bodyMedium!.copyWith(
                      color: Get.theme.colorScheme.inverseSurface,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
