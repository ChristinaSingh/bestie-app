import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class NewPasswordScreenController extends GetxController {
  TextEditingController passwordController = TextEditingController();
  TextEditingController cPasswordController = TextEditingController();

  FocusNode focusPassword = FocusNode();
  FocusNode focuscPassword = FocusNode();

  final isPassword = false.obs;
  final iscPassword = false.obs;
  void startListener() {

    focusPassword.addListener(onFocusChange);
    focuscPassword.addListener(onFocusChange);
  }

  void onFocusChange() {

    isPassword.value = focusPassword.hasFocus;
    iscPassword.value = focuscPassword.hasFocus;
  }

  final count = 0.obs;
  @override
  void onInit() {
    startListener();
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
