import 'dart:ui';

import 'package:bestie/app/common/progress_bar.dart';
import 'package:bestie/app/data/constants/icons_constant.dart';
import 'package:bestie/app/data/constants/image_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../controllers/new_password_screen_controller.dart';

class NewPasswordScreenView extends GetView<NewPasswordScreenController> {
  const NewPasswordScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Obx(
        () {
          controller.count.value;
          return ProgressBar(
            inAsyncCall: controller.inAsyncCall.value,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    ImageConstants.imgBoy,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned.fill(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                    child: Container(color: Colors.black.withOpacity(0)),
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          const Color(0xFF0a2830).withOpacity(0.24),
                          const Color(0xFF0a2830).withOpacity(0.87),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: SafeArea(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.px),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(height: 20.px),
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: Get.back,
                                  child: CommonWidgets.appIconsSvg(
                                    assetName: IconConstants.icBack,
                                    width: 32.px,
                                    height: 32.px,
                                  ),
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: Alignment.center,
                                    child: CommonWidgets.appIcons(
                                      assetName: ImageConstants.imgNewSplash,
                                      width: ResponsiveSize.widthPercentage(
                                          context, 40),
                                      height: ResponsiveSize.heightPercentage(
                                          context, 7),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 32.px),
                              ],
                            ),
                            SizedBox(height: 35.px),
                            Text(
                              'Set New Password',
                              textAlign: TextAlign.center,
                              style: MyTextStyle.whiteStyle20.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 22,
                              ),
                            ),
                            SizedBox(height: 8.px),
                            Text(
                              'Create a strong password for your account.',
                              style: MyTextStyle.whiteStyle14.copyWith(
                                fontSize: 16.px,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 44.px),
                            CommonWidgets.commonTextFieldForLoginSignUP(
                              focusNode: controller.focusPassword,
                              controller: controller.passwordController,
                              isCard: controller.isPassword.value,
                              filled: false,
                              obscureText: controller.isPasswordObscured.value,
                              keyboardType: TextInputType.visiblePassword,
                              fillColor: primaryColor.withOpacity(0.2),
                              contentPadding: const EdgeInsets.only(bottom: 10),
                              prefixIcon: SvgPicture.asset(
                                IconConstants.icPassword,
                                height: 20,
                                width: 20,
                              ),
                              hintText: 'New Password',
                              hintStyle: TextStyle(
                                color: newPrimaryColor,
                                fontSize: 16.px,
                                fontWeight: FontWeight.w700,
                              ),
                              suffixIcon: IconButton(
                                onPressed: controller.togglePasswordVisibility,
                                icon: Icon(
                                  controller.isPasswordObscured.value
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: newPrimaryColor,
                                  size: 20.px,
                                ),
                              ),
                            ),
                            CommonWidgets.commonTextFieldForLoginSignUP(
                              focusNode: controller.focuscPassword,
                              controller: controller.cPasswordController,
                              isCard: controller.iscPassword.value,
                              filled: false,
                              obscureText:
                                  controller.isConfirmPasswordObscured.value,
                              keyboardType: TextInputType.visiblePassword,
                              fillColor: primaryColor.withOpacity(0.2),
                              contentPadding: const EdgeInsets.only(bottom: 10),
                              prefixIcon: SvgPicture.asset(
                                IconConstants.icPassword,
                                height: 20,
                                width: 20,
                              ),
                              hintText: 'Confirm Password',
                              hintStyle: TextStyle(
                                color: newPrimaryColor,
                                fontSize: 16.px,
                                fontWeight: FontWeight.w700,
                              ),
                              suffixIcon: IconButton(
                                onPressed:
                                    controller.toggleConfirmPasswordVisibility,
                                icon: Icon(
                                  controller.isConfirmPasswordObscured.value
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: newPrimaryColor,
                                  size: 20.px,
                                ),
                              ),
                            ),
                            SizedBox(height: 6.px),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Use 8+ chars with Aa1@ format.',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12.px,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            SizedBox(height: 22.px),
                            CommonWidgets.commonElevatedButton(
                              onPressed: () {
                                controller.clickOnSetPassword(context);
                              },
                              borderRadius: 20.px,
                              buttonColor: newPrimaryColor,
                              child: Text(
                                'Update Password',
                                style: MyTextStyle.blackBold20.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            SizedBox(height: 30.px),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
