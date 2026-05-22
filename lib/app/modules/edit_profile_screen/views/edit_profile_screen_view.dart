// ──────────────────────────────────────────────────────────────────────────────
//  edit_profile_screen_view.dart
//  Place in: lib/app/modules/edit_profile_screen/views/
// ──────────────────────────────────────────────────────────────────────────────

import 'dart:io';

import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/common/common_widgets.dart';
import 'package:bestie/app/data/constants/icons_constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

import '../../../common/app_bar.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/edit_profile_screen_controller.dart';

class EditProfileScreenView extends GetView<EditProfileScreenController> {
  const EditProfileScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softWhiteNEw,
      appBar: buildAppBar(context),
      body: Obx(() {
        controller.count.value;
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.px, vertical: 16.px),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 24.px),

                // ── Title ──────────────────────────────────────────────
                Text(
                  StringConstants.editProfile,
                  style: MyTextStyle.whiteStyle18.copyWith(
                    fontSize: 22.px,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 6.px),
                Text(
                  'Update your personal information',
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 13.px,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                SizedBox(height: 32.px),

                // ── Avatar ─────────────────────────────────────────────
                _avatarSection(context),

                SizedBox(height: 36.px),

                // ── Form card ──────────────────────────────────────────
                _formCard(context),

                SizedBox(height: 32.px),

                // ── Update button ──────────────────────────────────────
                _updateButton(),

                SizedBox(height: 32.px),
              ],
            ),
          ),
        );
      }),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  AVATAR SECTION
  // ──────────────────────────────────────────────────────────────────────
  Widget _avatarSection(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            // ── Outer glow ring ────────────────────────────────────────
            Container(
              width: 108.px,
              height: 108.px,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [primaryColor, progressColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withOpacity(0.45),
                    blurRadius: 18,
                    spreadRadius: 2,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: EdgeInsets.all(3.px),
              child: _avatarImage(),
            ),

            // ── Camera button ──────────────────────────────────────────
            Positioned(
              right: 0,
              bottom: 0,
              child: GestureDetector(
                onTap: controller.pickImages,
                child: Container(
                  width: 34.px,
                  height: 34.px,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: progressColor,
                    border: Border.all(color: softWhiteNEw, width: 2.5),
                    boxShadow: [
                      BoxShadow(
                        color: progressColor.withOpacity(0.4),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.camera_alt_rounded,
                      color: Colors.white, size: 16),
                ),
              ),
            ),

            // ── Remove selection badge (only if new image picked) ──────
            if (controller.selectImage.value != null)
              Positioned(
                left: 0,
                bottom: 0,
                child: GestureDetector(
                  onTap: controller.removeSelectedImage,
                  child: Container(
                    width: 28.px,
                    height: 28.px,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.redAccent,
                      border: Border.all(color: softWhiteNEw, width: 2),
                    ),
                    child: const Icon(Icons.close_rounded,
                        color: Colors.white, size: 14),
                  ),
                ),
              ),
          ],
        ),

        SizedBox(height: 10.px),

        // ── Tap hint / "new image" badge ───────────────────────────────
        Obx(() => controller.selectImage.value != null
            ? Container(
                padding:
                    EdgeInsets.symmetric(horizontal: 12.px, vertical: 4.px),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(12.px),
                  border: Border.all(
                      color: primaryColor.withOpacity(0.45), width: 1),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.check_circle_rounded,
                        color: progressColor, size: 13.px),
                    SizedBox(width: 4.px),
                    Text(
                      'New photo selected',
                      style: TextStyle(
                        color: progressColor,
                        fontSize: 11.px,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              )
            : Text(
                'Tap camera icon to change photo',
                style: TextStyle(
                  color: Colors.grey.shade400,
                  fontSize: 11.5.px,
                ),
              )),
      ],
    );
  }

  Widget _avatarImage() {
    // New image selected locally
    if (controller.selectImage.value != null) {
      return ClipOval(
        child: Image.file(
          File(controller.selectImage.value!.path),
          width: 102.px,
          height: 102.px,
          fit: BoxFit.cover,
        ),
      );
    }

    // Loading shimmer
    if (controller.inAsyncCall.value) {
      return Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.white.withOpacity(0.8),
        child: Container(
          width: 102.px,
          height: 102.px,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
        ),
      );
    }

    // Network / default image
    return ClipOval(
      child: CommonWidgets.imageView(
        image: controller.profileImage.value.isEmpty
            ? StringConstants.defaultNetworkImage
            : controller.profileImage.value,
        height: 102.px,
        width: 102.px,
        fit: BoxFit.cover,
        borderRadius: BorderRadius.circular(51.px),
        defaultNetworkImage: StringConstants.defaultNetworkImage,
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  FORM CARD
  // ──────────────────────────────────────────────────────────────────────
  Widget _formCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.px),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.px),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Full Name ──────────────────────────────────────────────────
          _fieldLabel('Full Name', Icons.person_outline_rounded),
          SizedBox(height: 6.px),
          _inputField(
            controller: controller.nameController,
            hint: 'Enter your full name',
            keyboardType: TextInputType.name,
            prefixIcon: Icons.person_rounded,
          ),

          SizedBox(height: 20.px),

          // ── Phone ─────────────────────────────────────────────────────
          _fieldLabel('Phone Number', Icons.phone_outlined),
          SizedBox(height: 6.px),
          _inputField(
            controller: controller.phoneController,
            hint: 'Enter your phone number',
            keyboardType: TextInputType.phone,
            prefixIcon: Icons.phone_rounded,
          ),

          SizedBox(height: 20.px),

          // ── Email ─────────────────────────────────────────────────────
          _fieldLabel(
            'Email Address',
            Icons.email_outlined,
          ),
          SizedBox(height: 6.px),
          _inputField(
            controller: controller.emailController,
            hint: 'Enter your email',
            keyboardType: TextInputType.emailAddress,
            prefixIcon: Icons.email_rounded,
            readOnly: true, // ← email is now editable
          ),

          SizedBox(height: 4.px),
          Padding(
            padding: EdgeInsets.only(left: 12.px),
            child: Text(
              '✏️ You can not change your email address , its used for login and verification purposes.',
              style: TextStyle(
                color: progressColor.withOpacity(0.8),
                fontSize: 11.px,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _fieldLabel(String label, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 15.px, color: progressColor),
        SizedBox(width: 5.px),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey.shade700,
            fontSize: 13.px,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    required TextInputType keyboardType,
    required IconData prefixIcon,
    bool readOnly = false,
  }) {
    return Obx(() {
      // Force rebuild on count change so readOnly state updates with inAsyncCall
      this.controller.count.value;
      return TextField(
        controller: controller,
        keyboardType: keyboardType,
        readOnly: readOnly || this.controller.inAsyncCall.value,
        style: TextStyle(
          color: Colors.black,
          fontSize: 18,
          fontWeight: FontWeight.w400,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: hintColor,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
          prefixIcon:
              Icon(prefixIcon, color: progressColor.withOpacity(0.7), size: 20),
          filled: true,
          fillColor: readOnly ? Colors.grey.shade50 : softWhiteNEw,
          contentPadding:
              EdgeInsets.symmetric(horizontal: 18.px, vertical: 16.px),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(60.px),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(60.px),
            borderSide: BorderSide(color: Colors.grey.shade200, width: 1.2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(60.px),
            borderSide: const BorderSide(color: progressColor, width: 1.8),
          ),
        ),
      );
    });
  }

  // ──────────────────────────────────────────────────────────────────────
  //  UPDATE BUTTON
  // ──────────────────────────────────────────────────────────────────────
  Widget _updateButton() {
    return Obx(() {
      final loading = controller.inAsyncCall.value;
      final canUpdate = controller.hasChanges.value && !loading;

      return GestureDetector(
        onTap: canUpdate ? controller.onClickUpdateApiCalling : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: double.infinity,
          height: 56.px,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.px),
            gradient: canUpdate
                ? const LinearGradient(
                    colors: [primaryColor, progressColor],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  )
                : LinearGradient(
                    colors: [
                      Colors.grey.shade300,
                      Colors.grey.shade300,
                    ],
                  ),
            boxShadow: canUpdate
                ? [
                    BoxShadow(
                      color: primaryColor.withOpacity(0.45),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                    )
                  ]
                : [],
          ),
          child: Center(
            child: loading
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.2,
                          color:
                              canUpdate ? Colors.black87 : Colors.grey.shade500,
                        ),
                      ),
                      SizedBox(width: 10.px),
                      Text(
                        'Updating…',
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 16.px,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.check_rounded,
                        color:
                            canUpdate ? Colors.black87 : Colors.grey.shade400,
                        size: 20,
                      ),
                      SizedBox(width: 8.px),
                      Text(
                        StringConstants.updateProfile,
                        style: MyTextStyle.blackBold18.copyWith(
                          fontSize: 16.px,
                          fontWeight: FontWeight.w700,
                          color:
                              canUpdate ? Colors.black87 : Colors.grey.shade400,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      );
    });
  }
}
