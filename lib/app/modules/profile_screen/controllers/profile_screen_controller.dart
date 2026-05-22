import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/data/apis/api_constants/api_key_constants.dart';
import 'package:bestie/app/data/apis/api_methods/api_methods.dart';
import 'package:bestie/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/common_widgets.dart';
import '../../botton_nav_bar/controllers/botton_nav_bar_controller.dart';

class ProfileScreenController extends GetxController {
  final count = 0.obs;
  final isDeletingAccount = false.obs;
  final isDeletePasswordObscured = true.obs;
  final TextEditingController deletePasswordController =
      TextEditingController();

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
    deletePasswordController.dispose();
    super.onClose();
  }

  void increment() => count.value++;

  void goToProfile() => Get.toNamed(Routes.EDIT_PROFILE_SCREEN);

  void goToChangePassword() => Get.toNamed(Routes.CHANGE_PASSWORD_SCREEN);

  void goToHelpCenter() => Get.toNamed(Routes.HELP_CENTER_SCREEN);

  void goToPrivacyPolicy() => Get.toNamed(Routes.PRIVACY_POLICY_SCREEN);

  void logout() => showLogoutDialog(Get.context!);

  void openDeleteAccountDialog() => showDeleteAccountDialog(Get.context!);

  Future<void> logoutCode() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_id'); // Remove user user_id
    selectedIndex.value = 0;
    Get.offAllNamed(Routes.LOGIN_SCREEN);

    print("User logged out successfully.");
  }

  Future<void> deleteAccount() async {
    final password = deletePasswordController.text.trim();
    if (password.isEmpty) {
      CommonWidgets.showMyToastMessage("Please enter your password.");
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final userId = (prefs.getString(ApiKeyConstants.userId) ?? '').trim();
    if (userId.isEmpty) {
      CommonWidgets.showMyToastMessage("User not found. Please login again.");
      return;
    }

    isDeletingAccount.value = true;
    try {
      final response = await ApiMethods.deleteUserAccountApi(
        userId: userId,
        password: password,
      );

      final status = (response?[ApiKeyConstants.status] ?? '0').toString();
      if (status == '1') {
        if (Get.isDialogOpen ?? false) {
          Get.back();
        }
        await _clearAllSavedDataAndGoWelcome(
          message: (response?[ApiKeyConstants.message] ??
                  "Account deleted successfully")
              .toString(),
        );
      } else {
        CommonWidgets.showMyToastMessage(
          (response?[ApiKeyConstants.message] ??
                  "Unable to delete account. Please try again.")
              .toString(),
        );
      }
    } catch (e) {
      CommonWidgets.showMyToastMessage("Delete failed: $e");
    } finally {
      isDeletingAccount.value = false;
    }
  }

  Future<void> _clearAllSavedDataAndGoWelcome({String? message}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    selectedIndex.value = 0;

    if ((message ?? '').trim().isNotEmpty) {
      CommonWidgets.showMyToastMessage(message!.trim());
    }
    Get.offAllNamed(Routes.ONBOARDING_SCREEN);
  }

  void showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: softWhiteNEw,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Stack(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment:
                      CrossAxisAlignment.center, // Center-align content
                  children: [
                    SizedBox(height: 20),
                    Text(
                      'Log Out?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.w400),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Are you sure want to log out?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.w200),
                    ),
                    SizedBox(height: 20),
                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(40),
                          ),
                        ),
                        onPressed: () {
                          logoutCode();
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 24, vertical: 10),
                          child: Text(
                            'Log out',
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 18,
                                fontWeight: FontWeight.w200),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: CircleAvatar(
                      radius: 15,
                      backgroundColor: Colors.red,
                      child: Icon(Icons.close, size: 15, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void showDeleteAccountDialog(BuildContext context) {
    deletePasswordController.clear();
    isDeletePasswordObscured.value = true;
    isDeletingAccount.value = false;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return Obx(
          () => Dialog(
            backgroundColor: softWhiteNEw,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Stack(
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 18),
                      Text(
                        'Delete Account?',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Enter your password to permanently delete your account.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 16,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: deletePasswordController,
                        obscureText: isDeletePasswordObscured.value,
                        enabled: !isDeletingAccount.value,
                        decoration: InputDecoration(
                          hintText: 'Password',
                          fillColor: Colors.white,
                          filled: true,
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 12),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              isDeletePasswordObscured.toggle();
                            },
                            icon: Icon(
                              isDeletePasswordObscured.value
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: box1Color,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: isDeletingAccount.value
                                  ? null
                                  : () => Get.back(),
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(color: box1Color),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: Text(
                                'Cancel',
                                style: TextStyle(
                                  color: box1Color,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: isDeletingAccount.value
                                  ? null
                                  : deleteAccount,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: secondaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: isDeletingAccount.value
                                  ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : Text(
                                      'Delete',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: GestureDetector(
                      onTap: isDeletingAccount.value ? null : () => Get.back(),
                      child: CircleAvatar(
                        radius: 15,
                        backgroundColor: Colors.red,
                        child: const Icon(Icons.close,
                            size: 15, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
