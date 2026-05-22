import 'package:bestie/app/data/apis/api_methods/api_methods.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../data/apis/api_constants/api_key_constants.dart';
import '../views/help_center_screen_view.dart';

class HelpCenterScreenController extends GetxController {
  var selectedTab = 'FAQ'.obs;
  var tabIndex = 0.obs; // 0 = FAQ, 1 = Contact Us
  var isLoading = true.obs;

  var showLoading = false.obs;
  var faqList = <FaqModel>[].obs;
  var expandedIndex = (-1).obs;
  String userId = '';
  final count = 0.obs;

  TextEditingController fullNameController = TextEditingController();
  TextEditingController messageController = TextEditingController();

  @override
  Future<void> onInit() async {
    super.onInit();
    final prefs = await SharedPreferences.getInstance();
    userId = prefs.getString(ApiKeyConstants.userId) ?? '';
    fetchFaqs();
  }

  void changeTab(int index) {
    tabIndex.value = index;
  }

  Future<void> fetchFaqs() async {
    try {
      isLoading.value = true;

      final response =
          await Dio().get("https://api.bestie.study/besties/faq");

      if (response.data["status"] == "1") {
        final List data = response.data["faqs"];
        faqList.value = data.map((e) => FaqModel.fromJson(e)).toList();
      }
    } catch (e) {
      print("FAQ Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void sendMessage() async {
    showLoading.value = true;

    if(fullNameController.text.trim().isEmpty || messageController.text.trim().isEmpty){
      Get.snackbar(
        "Error",
        "Please fill all fields",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      showLoading.value = false;
      return;
    }

    String result = await ApiMethods.sendContactForm(
      userId: userId,
      subject: fullNameController.text.trim(),
      message: messageController.text.trim(),
    );
    fullNameController.clear();
    messageController.clear();
    showLoading.value = false;

    Get.snackbar(
      "Message",
      result,
      backgroundColor: Colors.white,
      colorText: Colors.black,
    );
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
