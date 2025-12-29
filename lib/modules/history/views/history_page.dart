import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:meet_dentist_app/constants/colors_constant.dart';
import 'package:meet_dentist_app/constants/sizes_constant.dart';
import 'package:meet_dentist_app/helpers/bottom_sheet_helper.dart';
import 'package:meet_dentist_app/modules/history/controllers/history_controller.dart';
import 'package:meet_dentist_app/modules/history/models/history_model.dart';
import 'package:meet_dentist_app/widgets/custom_form_input.dart';
import 'package:meet_dentist_app/widgets/custom_image_network.dart';
import 'package:meet_dentist_app/widgets/custom_primary_button.dart';
import 'package:shimmer/shimmer.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final HistoryController controller = Get.put(HistoryController());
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
            Text('History', style: Get.textTheme.titleMedium),
          ],
        ),
      ),
      body: Obx(
        () => controller.isLoading.value
            ? ListView.separated(
                padding: EdgeInsets.symmetric(
                  horizontal: Sizes.s16,
                  vertical: Sizes.s24,
                ),
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Shimmer.fromColors(
                    baseColor: AppColors.outlineColor,
                    highlightColor: Colors.white,
                    child: Container(
                      height: Sizes.s80,
                      width: Get.width,
                      decoration: BoxDecoration(
                        color: Get.theme.colorScheme.onBackground,
                        borderRadius: BorderRadius.circular(Sizes.s12),
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) =>
                    SizedBox(height: Sizes.s12),
              )
            : ListView.separated(
                padding: EdgeInsets.symmetric(
                  horizontal: Sizes.s16,
                  vertical: Sizes.s24,
                ),
                itemBuilder: (context, index) {
                  var data = controller.historyList[index];

                  return Container(
                    padding: EdgeInsets.all(Sizes.s12),
                    decoration: BoxDecoration(
                      color: Get.theme.colorScheme.onBackground,
                      borderRadius: BorderRadius.circular(Sizes.s12),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(Sizes.s12),
                          child: CustomImageNetwork(
                            path: data.doctorPhoto!,
                            height: Sizes.s60,
                            width: Sizes.s60,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: Sizes.s12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                DateFormat(
                                  "EEE, dd MMM yyyy",
                                ).format(data.datetime!),
                                style: Get.textTheme.labelMedium,
                              ),
                              Text(
                                DateFormat("hh:mm a").format(data.datetime!),
                                style: Get.textTheme.labelLarge,
                              ),
                              SizedBox(height: Sizes.s4),
                              Text(
                                data.doctorName ?? "-",
                                style: Get.textTheme.bodyMedium!.copyWith(
                                  color: Get.theme.colorScheme.inverseSurface,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: Sizes.s12),
                        StatusCard(data: data),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) =>
                    SizedBox(height: Sizes.s12),
                itemCount: controller.historyList.length,
              ),
      ),
    );
  }
}

class StatusCard extends StatelessWidget {
  const StatusCard({super.key, required this.data});

  final HistoryModel data;

  @override
  Widget build(BuildContext context) {
    String? label;
    Color? color;
    switch (data.status) {
      case "pending":
        label = "Pending";
        color = AppColors.warningColor;
        break;
      case "canceled":
        label = "Canceled";
        color = AppColors.dangerColor;
        break;
      case "finished":
        label = "Finished";
        color = AppColors.successColor;
        break;
      default:
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: Sizes.s8,
            vertical: Sizes.s2,
          ),
          decoration: BoxDecoration(
            color: color!.withOpacity(0.1),
            borderRadius: BorderRadius.circular(Sizes.s24),
          ),
          child: Text(
            label!,
            style: Get.textTheme.bodyMedium!.copyWith(color: color),
          ),
        ),
        if (data.status == "finished") ...[
          SizedBox(height: Sizes.s12),
          SizedBox(
            height: Sizes.s24,
            child: ElevatedButton(
              onPressed: () => createReview(data),
              style: ElevatedButton.styleFrom(
                backgroundColor: Get.theme.colorScheme.primary,
                padding: EdgeInsets.symmetric(
                  horizontal: Sizes.s8,
                  vertical: Sizes.s4,
                ),
                alignment: Alignment.center,
              ),
              child: Text(
                "Create Review",
                style: Get.textTheme.bodyLarge!.copyWith(
                  color: AppColors.whiteColor,
                  fontSize: FontSizes.s8,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  void createReview(HistoryModel data) {
    final HistoryController controller = Get.find();
    var formKey = GlobalKey<FormState>();
    var rating = 0.0.obs;
    var commentController = TextEditingController();
    BottomSheetHelper.showBottomSheet(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: Sizes.s16),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Create Review", style: Get.textTheme.titleLarge),
              SizedBox(height: Sizes.s24),
              Obx(
                () => StarRating(
                  color: AppColors.warning2Color,
                  size: Sizes.s30,
                  rating: rating.value,
                  onRatingChanged: (rate) {
                    rating.value = rate;
                  },
                  starCount: 5,
                  borderColor: AppColors.warning2Color,
                ),
              ),
              SizedBox(height: Sizes.s16),
              CustomFormInput(
                label: "Comment",
                hintText: "Comment",
                keyboardType: TextInputType.multiline,
                maxLines: 3,
                textInputAction: TextInputAction.done,
                controller: commentController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter comment";
                  }
                  return null;
                },
              ),
              SizedBox(height: Sizes.s16),
              CustomPrimaryButton(
                onPress: () {
                  if (formKey.currentState!.validate() && rating.value > 0) {
                    controller.createReview(
                      rating.value,
                      commentController.text,
                      data.doctorId!,
                    );
                  }
                },
                text: "Create",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
