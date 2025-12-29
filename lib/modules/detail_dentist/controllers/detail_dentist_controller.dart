// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:meet_dentist_app/helpers/dialog_helper.dart';
import 'package:meet_dentist_app/helpers/snackbar_helper.dart';
import 'package:meet_dentist_app/modules/detail_dentist/models/doctor_model.dart';
import 'package:meet_dentist_app/modules/detail_dentist/models/review_model.dart';
import 'package:meet_dentist_app/modules/detail_dentist/repositorys/detail_dentist_repository.dart';
import 'package:meet_dentist_app/modules/profile/models/user_me_model.dart';
import 'package:meet_dentist_app/services/service_preferences.dart';

class DetailDentistController extends GetxController {
  final String id;
  DetailDentistController(this.id);

  UserMeModel? user = PreferenceService.getProfileMe();

  DetailDentistRepository repository = DetailDentistRepository();
  var isLoading = false.obs;
  var doctorDetail = Rxn<DoctorModel>();

  var isLoadingReview = false.obs;
  var reviewList = <ReviewModel>[].obs;
  var reviewAverage = 0.0.obs;

  var formKey = GlobalKey<FormState>();
  var dateController = TextEditingController();
  var timeController = TextEditingController();
  var date = Rxn<DateTime>();

  Future<void> getDetailDentist() async {
    isLoading.value = true;
    try {
      doctorDetail.value = await repository.getDetailDentist(id);
      await getReviewList();
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
    }
  }

  Future<void> getReviewList() async {
    isLoading.value = true;
    try {
      reviewList.value = await repository.getReview(id);
      reviewAverage.value =
          reviewList.value.map((e) => e.rating).reduce((a, b) => a! + b!)! /
          reviewList.value.length;
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
    }
  }

  Future<void> selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      date.value = picked;
      dateController.text = DateFormat("dd MMM yyyy").format(picked);
    }
  }

  Future<void> selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: Get.context!,
      initialTime: TimeOfDay.now(),
      initialEntryMode: TimePickerEntryMode.input,
    );
    if (picked != null) {
      date.value = date.value!.copyWith(
        hour: picked.hour,
        minute: picked.minute,
      );
      timeController.text = picked.format(Get.context!);
    }
  }

  Future<void> makeAppointment() async {
    if (formKey.currentState!.validate()) {
      Get.back();
      DialogHelper.showLoading();
      final resp = await repository.makeAppointment({
        'datetime': date.value!.toIso8601String(),
        'status': "pending",
        'doctor_id': doctorDetail.value!.id,
        'doctor_name': doctorDetail.value!.name,
        'doctor_photo': doctorDetail.value!.photo,
      }, user!.id!);

      if (resp) {
        DialogHelper.hideLoading();
        SnackbarHelper.showSuccess(
          description: "Your appointment has been successfully scheduled",
        );
      }

      try {} catch (e) {
        DialogHelper.hideLoading();
        SnackbarHelper.showError(description: e.toString());
      }
    }
  }

  String statusReview(double rating) {
    if (rating == 5) {
      return "excellent";
    } else if (rating >= 4) {
      return "good";
    } else if (rating >= 3) {
      return "average";
    } else if (rating >= 2) {
      return "bad";
    } else if (rating == 0) {
      return "no reviews yet";
    } else {
      return "very Bad";
    }
  }

  @override
  void onInit() {
    getDetailDentist();
    super.onInit();
  }
}
