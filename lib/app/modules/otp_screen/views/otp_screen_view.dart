import 'dart:ui';

import 'package:bestie/app/common/progress_bar.dart';
import 'package:bestie/app/data/constants/icons_constant.dart';
import 'package:bestie/app/data/constants/image_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../routes/app_pages.dart';
import '../controllers/otp_screen_controller.dart';

class OtpScreenView extends GetView<OtpScreenController> {
  const OtpScreenView({super.key});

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
                                  onTap: () {
                                    if (controller.isSignUpFlow) {
                                      Get.offAllNamed(Routes.LOGIN_SCREEN);
                                      return;
                                    }
                                    Get.back();
                                  },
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
                              controller.screenTitle,
                              textAlign: TextAlign.center,
                              style: MyTextStyle.whiteStyle20.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 22,
                              ),
                            ),
                            SizedBox(height: 8.px),
                            Text(
                              controller.maskedIdentifier.isEmpty
                                  ? 'Enter the OTP code sent to you.'
                                  : 'Enter the OTP sent to ${controller.maskedIdentifier}.',
                              style: MyTextStyle.whiteStyle14.copyWith(
                                fontSize: 16.px,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 50.px),
                            CommonWidgets.commonOtpView(
                              controller: controller.otpController,
                              width: 64.px,
                              height: 64.px,
                              activeColor: primaryColor,
                              selectedColor: primaryColor,
                              activeFillColor: Colors.white,
                              selectedFillColor: Colors.white,
                            ),
                            SizedBox(height: 18.px),
                            TextButton(
                              onPressed: () {
                                controller.resendOtp(context);
                              },
                              child: Text(
                                'Resend OTP',
                                style: TextStyle(
                                  color: newPrimaryColor,
                                  fontSize: 14.px,
                                  decoration: TextDecoration.underline,
                                  decorationColor: newPrimaryColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            SizedBox(height: 22.px),
                            CommonWidgets.commonElevatedButton(
                              onPressed: () {
                                controller.clickOnVerifyOtp(context);
                              },
                              borderRadius: 20.px,
                              buttonColor: newPrimaryColor,
                              child: Text(
                                controller.actionButtonText,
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
