import 'package:get/get.dart';
import 'package:meet_dentist_app/helpers/dialog_helper.dart';
import 'package:meet_dentist_app/helpers/snackbar_helper.dart';
import 'package:meet_dentist_app/modules/history/models/history_model.dart';
import 'package:meet_dentist_app/modules/history/repositorys/history_repository.dart';
import 'package:meet_dentist_app/modules/profile/models/user_me_model.dart';
import 'package:meet_dentist_app/services/service_preferences.dart';

class HistoryController extends GetxController {
  final UserMeModel? user = PreferenceService.getProfileMe();
  final HistoryRepository repository = HistoryRepository();

  var isLoading = false.obs;
  var historyList = <HistoryModel>[].obs;

  Future<void> getHistoryList() async {
    isLoading.value = true;
    try {
      historyList.value = await repository.getHistory(user!.id!);
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
    }
  }

  Future<void> createReview(double rating, String comment, String id) async {
    Get.back();
    DialogHelper.showLoading();
    final resp = await repository.cretateReview({
      'rating': rating,
      'comment': comment,
      'user_id': user!.id,
      'user_name': user!.name,
      'user_photo': user!.photo,
    }, id);

    if (resp) {
      DialogHelper.hideLoading();
      SnackbarHelper.showSuccess(
        description: "Your review has been successfully submitted",
      );
    }

    try {} catch (e) {
      DialogHelper.hideLoading();
      SnackbarHelper.showError(description: e.toString());
    }
  }

  @override
  void onInit() {
    getHistoryList();
    super.onInit();
  }
}
