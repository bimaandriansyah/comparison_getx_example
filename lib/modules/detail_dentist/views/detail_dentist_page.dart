import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:meet_dentist_app/constants/colors_constant.dart';
import 'package:meet_dentist_app/constants/sizes_constant.dart';
import 'package:meet_dentist_app/helpers/bottom_sheet_helper.dart';
import 'package:meet_dentist_app/modules/detail_dentist/controllers/detail_dentist_controller.dart';
import 'package:meet_dentist_app/widgets/custom_form_input.dart';
import 'package:meet_dentist_app/widgets/custom_image_network.dart';
import 'package:meet_dentist_app/widgets/custom_primary_button.dart';

class DetailDentistPage extends StatelessWidget {
  static const routeName = '/detail-dentist';
  const DetailDentistPage({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final DetailDentistController controller = Get.put(
      DetailDentistController(id),
    );
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Dentist', style: Get.textTheme.titleMedium),
      ),
      bottomNavigationBar: Obx(
        () => controller.isLoading.value
            ? SizedBox.shrink()
            : Container(
                color: Get.theme.colorScheme.onBackground,
                padding: EdgeInsets.all(Sizes.s16),
                child: SafeArea(
                  child: CustomPrimaryButton(
                    onPress: () => makeAppointment(),
                    text: "Make Appointment",
                  ),
                ),
              ),
      ),
      body: Obx(
        () => controller.isLoading.value
            ? Center(
                child: CircularProgressIndicator(
                  color: Get.theme.colorScheme.primary,
                ),
              )
            : SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: Sizes.s16,
                  vertical: Sizes.s24,
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(Sizes.s12),
                                child: CustomImageNetwork(
                                  path: controller.doctorDetail.value!.photo!,
                                  height: Sizes.s260,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                left: 0,
                                child: Container(
                                  height: Sizes.s40,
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
                        SizedBox(width: Sizes.s12),
                        Expanded(
                          flex: 3,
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
                                      color: AppColors.successColor.withOpacity(
                                        0.1,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        Sizes.s24,
                                      ),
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
                                      color: AppColors.greyColor.withOpacity(
                                        0.1,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        Sizes.s24,
                                      ),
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
                              Text(
                                controller.doctorDetail.value!.name ?? "-",
                                style: Get.textTheme.titleLarge,
                              ),
                              SizedBox(height: Sizes.s8),
                              Text(
                                controller.doctorDetail.value!.specialization!
                                    .join(", "),
                                style: Get.textTheme.bodyMedium!.copyWith(
                                  color: Get.theme.colorScheme.inverseSurface,
                                ),
                              ),
                              SizedBox(height: Sizes.s12),
                              InfoItem(
                                icon: IconlyBold.location,
                                label: "Address",
                                value:
                                    controller.doctorDetail.value!.address ??
                                    "-",
                              ),
                              SizedBox(height: Sizes.s12),
                              InfoItem(
                                icon: IconlyBold.call,
                                label: "Phone Number",
                                value:
                                    controller
                                        .doctorDetail
                                        .value!
                                        .phoneNumber ??
                                    "-",
                              ),
                              SizedBox(height: Sizes.s12),
                              InfoItem(
                                icon: IconlyBold.message,
                                label: "Email",
                                value:
                                    controller.doctorDetail.value!.email ?? "-",
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: Sizes.s16),
                    Container(
                      width: Get.width,
                      padding: EdgeInsets.all(Sizes.s12),
                      decoration: BoxDecoration(
                        color: Get.theme.colorScheme.onBackground.withOpacity(
                          0.5,
                        ),
                        borderRadius: BorderRadius.circular(Sizes.s12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("About", style: Get.textTheme.labelLarge),
                          SizedBox(height: Sizes.s8),
                          Text(
                            controller.doctorDetail.value!.desc ?? "-",
                            style: Get.textTheme.bodyMedium!.copyWith(
                              color: Get.theme.colorScheme.inverseSurface,
                            ),
                            textAlign: TextAlign.justify,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: Sizes.s16),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(Sizes.s12),
                            decoration: BoxDecoration(
                              color: Get.theme.colorScheme.onBackground
                                  .withOpacity(0.5),
                              borderRadius: BorderRadius.circular(Sizes.s12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Experience",
                                  style: Get.textTheme.labelLarge,
                                ),
                                SizedBox(height: Sizes.s8),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      "${DateTime.now().year - controller.doctorDetail.value!.since!}",
                                      style: Get.textTheme.displayLarge,
                                    ),
                                    SizedBox(width: Sizes.s6),
                                    Expanded(
                                      child: RichText(
                                        text: TextSpan(
                                          text: "Years of experience since ",
                                          style: Get.textTheme.bodyMedium!
                                              .copyWith(
                                                color: Get
                                                    .theme
                                                    .colorScheme
                                                    .inverseSurface,
                                                fontSize: FontSizes.s9,
                                              ),
                                          children: [
                                            TextSpan(
                                              text: controller
                                                  .doctorDetail
                                                  .value!
                                                  .since
                                                  .toString(),
                                              style: Get.textTheme.bodyMedium!
                                                  .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: FontSizes.s9,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: Sizes.s16),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(Sizes.s12),
                            decoration: BoxDecoration(
                              color: Get.theme.colorScheme.onBackground
                                  .withOpacity(0.5),
                              borderRadius: BorderRadius.circular(Sizes.s12),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Rating", style: Get.textTheme.labelLarge),
                                SizedBox(height: Sizes.s8),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      "${controller.reviewAverage.value}",
                                      style: Get.textTheme.displayLarge,
                                    ),
                                    SizedBox(width: Sizes.s2),
                                    Icon(
                                      IconlyBold.star,
                                      color: AppColors.warning2Color,
                                      size: Sizes.s28,
                                    ),
                                    SizedBox(width: Sizes.s6),
                                    Expanded(
                                      child: RichText(
                                        text: TextSpan(
                                          text: "This rating is ",
                                          style: Get.textTheme.bodyMedium!
                                              .copyWith(
                                                color: Get
                                                    .theme
                                                    .colorScheme
                                                    .inverseSurface,
                                                fontSize: FontSizes.s9,
                                              ),
                                          children: [
                                            TextSpan(
                                              text: controller.statusReview(
                                                controller.reviewAverage.value,
                                              ),
                                              style: Get.textTheme.bodyMedium!
                                                  .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: FontSizes.s9,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: Sizes.s16),
                    Container(
                      width: Get.width,
                      padding: EdgeInsets.all(Sizes.s12),
                      decoration: BoxDecoration(
                        color: Get.theme.colorScheme.onBackground.withOpacity(
                          0.5,
                        ),
                        borderRadius: BorderRadius.circular(Sizes.s12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("Reviews", style: Get.textTheme.labelLarge),
                          SizedBox(height: Sizes.s12),
                          controller.reviewList.isEmpty
                              ? Center(child: Text("No Review Data"))
                              : ListView.separated(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    var data = controller.reviewList[index];
                                    return Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            Sizes.s40,
                                          ),
                                          child: CustomImageNetwork(
                                            path: data.userPhoto ?? "",
                                            height: Sizes.s36,
                                            width: Sizes.s36,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        SizedBox(width: Sizes.s12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                data.userName ?? "-",
                                                style: Get.textTheme.bodyLarge,
                                              ),
                                              SizedBox(height: Sizes.s2),
                                              Text(
                                                data.comment ?? "-",
                                                style: Get.textTheme.bodyMedium!
                                                    .copyWith(
                                                      color: Get
                                                          .theme
                                                          .colorScheme
                                                          .inverseSurface,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(width: Sizes.s12),
                                        Row(
                                          children: [
                                            Text(
                                              "${data.rating!.toStringAsFixed(1)}",
                                              style: Get.textTheme.labelLarge,
                                            ),
                                            SizedBox(width: Sizes.s2),
                                            Icon(
                                              IconlyBold.star,
                                              color: AppColors.warning2Color,
                                              size: Sizes.s16,
                                            ),
                                          ],
                                        ),
                                      ],
                                    );
                                  },
                                  separatorBuilder: (context, index) => Divider(
                                    height: Sizes.s24,
                                    color: Get.theme.colorScheme.inverseSurface
                                        .withOpacity(0.1),
                                  ),
                                  itemCount: controller.reviewList.length,
                                ),
                        ],
                      ),
                    ),
                    SizedBox(height: Sizes.s24),
                  ],
                ),
              ),
      ),
    );
  }

  void makeAppointment() {
    final DetailDentistController controller = Get.find();
    BottomSheetHelper.showBottomSheet(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: Sizes.s16),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Make Appointment", style: Get.textTheme.titleLarge),
              SizedBox(height: Sizes.s24),
              CustomFormInput(
                label: "Choose Date",
                hintText: "Choose Date",
                keyboardType: TextInputType.none,
                textInputAction: TextInputAction.done,
                controller: controller.dateController,
                suffixIcon: Icon(
                  IconlyLight.calendar,
                  color: Get.theme.colorScheme.inverseSurface,
                ),
                readOnly: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please choose date";
                  }
                  return null;
                },
                onTap: () {
                  controller.selectDate();
                },
              ),
              SizedBox(height: Sizes.s16),
              CustomFormInput(
                label: "Choose Time",
                hintText: "Choose Time",
                keyboardType: TextInputType.none,
                textInputAction: TextInputAction.done,
                controller: controller.timeController,
                suffixIcon: Icon(
                  IconlyLight.time_circle,
                  color: Get.theme.colorScheme.inverseSurface,
                ),
                readOnly: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please choose time";
                  }
                  return null;
                },
                onTap: () {
                  controller.selectTime();
                },
              ),
              SizedBox(height: Sizes.s16),
              CustomPrimaryButton(
                onPress: () => controller.makeAppointment(),
                text: "Make",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class InfoItem extends StatelessWidget {
  const InfoItem({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              color: Get.theme.colorScheme.inverseSurface,
              size: Sizes.s16,
            ),
            SizedBox(width: Sizes.s4),
            Text(
              label,
              style: Get.textTheme.bodyMedium!.copyWith(
                color: Get.theme.colorScheme.inverseSurface,
              ),
            ),
          ],
        ),
        SizedBox(height: Sizes.s2),
        Text(value, style: Get.textTheme.bodyMedium!),
      ],
    );
  }
}
