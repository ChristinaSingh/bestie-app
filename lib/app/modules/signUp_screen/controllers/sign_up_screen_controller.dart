import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class SignUpScreenController extends GetxController {

  TextEditingController nameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  FocusNode focusName = FocusNode();
  FocusNode focusMobile = FocusNode();
  FocusNode focusEmail = FocusNode();
  FocusNode focusPassword = FocusNode();

  final isName = false.obs;
  final isMobile = false.obs;
  final isEmail = false.obs;
  final isPassword = false.obs;

  void startListener() {
    focusName.addListener(onFocusChange);
    focusMobile.addListener(onFocusChange);
    focusEmail.addListener(onFocusChange);
    focusPassword.addListener(onFocusChange);
  }

  void onFocusChange() {
    isName.value = focusName.hasFocus;
    isMobile.value = focusMobile.hasFocus;
    isEmail.value = focusEmail.hasFocus;
    isPassword.value = focusPassword.hasFocus;
  }


  final count = 0.obs;

  @override
  void onInit() {
    startListener();
    super.onInit();
  }

  @override
  void onClose() {
    nameController.dispose();
    mobileController.dispose();
    emailController.dispose();
    passwordController.dispose();

    focusName.dispose();
    focusMobile.dispose();
    focusEmail.dispose();
    focusPassword.dispose();

    super.onClose();
  }

  void increment() => count.value++;
}
