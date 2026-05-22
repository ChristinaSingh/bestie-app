import 'package:get/get.dart';

import '../../../data/apis/api_methods/api_methods.dart';

class PrivacyPolicyScreenController extends GetxController {
  var isLoading = true.obs;
  var policy = Rxn<PrivacyPolicyModel>();

  final count = 0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPolicy();
  }

  void fetchPolicy() async {
    isLoading.value = true;

    policy.value = await ApiMethods.getPrivacyPolicy();

    isLoading.value = false;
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

class PrivacyPolicyModel {
  final String heading;
  final String text;

  PrivacyPolicyModel({required this.heading, required this.text});

  factory PrivacyPolicyModel.fromJson(Map<String, dynamic> json) {
    return PrivacyPolicyModel(
      heading: json["heading1"] ?? "",
      text: json["text1"] ?? "",
    );
  }
}
