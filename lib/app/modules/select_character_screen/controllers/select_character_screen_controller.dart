import 'package:get/get.dart';

class SelectCharacterScreenController extends GetxController {

  var selectedGender = 'male'.obs;

  void selectGender(String gender) {
    selectedGender.value = gender;
  }
  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
