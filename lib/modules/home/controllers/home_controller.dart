import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:meet_dentist_app/modules/home/models/doctor_model.dart';
import 'package:meet_dentist_app/modules/home/repositorys/home_repository.dart';

class HomeController extends GetxController {
  HomeRepository repository = HomeRepository();
  User user = FirebaseAuth.instance.currentUser!;

  var isLoading = false.obs;
  var doctorList = <DoctorModel>[].obs;

  Future<void> getDoctorList() async {
    isLoading.value = true;
    try {
      doctorList.value = await repository.getDoctorList();
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    getDoctorList();
    super.onInit();
  }
}
