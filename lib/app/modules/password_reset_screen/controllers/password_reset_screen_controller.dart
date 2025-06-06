import 'package:bestie/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class PasswordResetScreenController extends GetxController {
  final count = 0.obs;
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
 RxInt selectedOption = 1.obs ;

  void submit() {
    Get.toNamed(Routes.OTP_SCREEN);
    // final phone = phoneController.text.trim();
    // final email = emailController.text.trim();
    //
    // if (phone.isEmpty && email.isEmpty) {
    //   Get.snackbar(
    //     'Input Required',
    //     'Please enter either phone number or email.',
    //     snackPosition: SnackPosition.BOTTOM,
    //   );
    //   return;
    // }
    //
    // String method;
    // if (phone.isNotEmpty) {
    //   method = 'SMS to $phone';
    // } else {
    //   method = 'Email to $email';
    // }
    //
    // Get.snackbar(
    //   'Method Selected',
    //   'You have chosen to reset via $method.',
    //   snackPosition: SnackPosition.BOTTOM,
    // );
  }

  void increment() => count.value++;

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
    phoneController.dispose();
    emailController.dispose();
    super.onClose();
  }
}
