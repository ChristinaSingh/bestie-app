import 'package:bestie/app/routes/app_pages.dart';
import 'package:get/get.dart';

class SplashScreenController extends GetxController {
  //TODO: Implement SplashScreenController

  final count = 0.obs;
  @override
  void onInit() {
    manageSession();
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

  void manageSession() async {
    await Future.delayed(const Duration(seconds: 3));
    Get.toNamed(Routes.ONBOARDING_SCREEN) ;

  }


}
