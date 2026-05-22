// ──────────────────────────────────────────────────────────────────────────────
//  edit_profile_screen_controller.dart
//  Place in: lib/app/modules/edit_profile_screen/controllers/
// ──────────────────────────────────────────────────────────────────────────────

import 'dart:io';
import 'package:bestie/app/data/apis/api_models/update_profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/common_methods.dart';
import '../../../common/common_widgets.dart';
import '../../../common/image_pick_and_crop.dart';
import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../data/apis/api_methods/api_methods.dart';
import '../../../data/constants/string_constants.dart';
import '../../home_screen/controllers/home_screen_controller.dart';

class EditProfileScreenController extends GetxController {
  final nameController  = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController(); // ← now editable

  final RxBool inAsyncCall      = true.obs;
  final RxBool isUploadingImage = false.obs;
  final RxBool hasChanges       = false.obs;

  final count = 0.obs;

  String userId = '';
  final profileImage = ''.obs;
  final selectImage  = Rxn<File>();

  // Track original values to detect changes
  String _originalName  = '';
  String _originalPhone = '';
  String _originalEmail = '';

  // ─────────────────────────────────────────────────────────────────────
  @override
  Future<void> onInit() async {
    super.onInit();
    final prefs = await SharedPreferences.getInstance();
    userId = prefs.getString(ApiKeyConstants.userId) ?? '';
    await getProfile();

    // Listen for text changes to enable/disable update button
    nameController.addListener(_onFieldChanged);
    phoneController.addListener(_onFieldChanged);
    emailController.addListener(_onFieldChanged);
  }

  @override
  void onClose() {
    nameController
      ..removeListener(_onFieldChanged)
      ..dispose();
    phoneController
      ..removeListener(_onFieldChanged)
      ..dispose();
    emailController
      ..removeListener(_onFieldChanged)
      ..dispose();
    super.onClose();
  }

  void _onFieldChanged() {
    hasChanges.value = nameController.text.trim()  != _originalName  ||
        phoneController.text.trim() != _originalPhone ||
        emailController.text.trim() != _originalEmail ||
        selectImage.value != null;
  }

  void increment() => count.value++;

  // ─────────────────────────────────────────────────────────────────────
  //  GET PROFILE
  // ─────────────────────────────────────────────────────────────────────
  Future<void> getProfile() async {
    inAsyncCall.value = true;
    try {
      final homeController = Get.find<HomeScreenController>();
      await homeController.getUserProfile();
      final profile = homeController.userProfile.value?.result;

      if (profile != null) {
        nameController.text  = profile.name  ?? '';
        phoneController.text = profile.phone ?? '';
        emailController.text = profile.email ?? '';  // plain email, editable
        profileImage.value   = profile.profilePic ?? '';

        _originalName  = nameController.text.trim();
        _originalPhone = phoneController.text.trim();
        _originalEmail = emailController.text.trim();

        hasChanges.value = false;
      }
    } catch (e) {
      CommonWidgets.showMyToastMessage('Failed to load profile');
    } finally {
      inAsyncCall.value = false;
      increment();
    }
  }

  // ─────────────────────────────────────────────────────────────────────
  //  PICK IMAGE
  // ─────────────────────────────────────────────────────────────────────
  Future<void> pickImages() async {
    final picked = await ImagePickerAndCropper.pickImage(
      color: Colors.deepPurple,
      wantCropper: true,
      context: Get.context!,
    );
    if (picked != null) {
      selectImage.value = picked;
      hasChanges.value  = true;
      increment();
    }
  }

  void removeSelectedImage() {
    selectImage.value = null;
    _onFieldChanged();
    increment();
  }

  // ─────────────────────────────────────────────────────────────────────
  //  UPDATE PROFILE
  // ─────────────────────────────────────────────────────────────────────
  Future<void> onClickUpdateApiCalling() async {
    if (!(await CommonWidgets.internetConnectionCheckerMethod())) {
      CommonWidgets.snackBarView(
          title: 'Please Check Your Internet Connection', success: false);
      return;
    }

    final name  = nameController.text.trim();
    final phone = phoneController.text.trim();
    final email = emailController.text.trim();

    if (name.isEmpty && phone.isEmpty && email.isEmpty) {
      CommonWidgets.showMyToastMessage(StringConstants.allFieldsRequired);
      return;
    }

    inAsyncCall.value = true;
    CommonMethods.unFocsKeyBoard();

    try {
      final bodyParams = <String, String>{
        ApiKeyConstants.userId     : userId,
        ApiKeyConstants.fullName   : name,
        ApiKeyConstants.phoneNumber: phone,
        ApiKeyConstants.email      : email,   // ← send updated email
      };

      final UpdateProfile? result = await ApiMethods.updateProfileApi(
        bodyParams: bodyParams,
        image: selectImage.value,
      );

      if (result != null && result.status != '0') {
        // Update fields from response
        nameController.text  = result.result?.name  ?? name;
        phoneController.text = result.result?.phone ?? phone;
        emailController.text = result.result?.email ?? email;
        profileImage.value   = result.result?.profilePic ?? profileImage.value;

        _originalName  = nameController.text.trim();
        _originalPhone = phoneController.text.trim();
        _originalEmail = emailController.text.trim();

        selectImage.value = null;
        hasChanges.value  = false;

        CommonWidgets.showMyToastMessage('Profile updated successfully ✓');
        await getProfile();
      } else {
        CommonWidgets.showMyToastMessage(result?.message ?? 'Update failed');
      }
    } catch (_) {
      CommonWidgets.showMyToastMessage('Enter unique email and phone number');
    } finally {
      inAsyncCall.value = false;
      increment();
    }
  }
}