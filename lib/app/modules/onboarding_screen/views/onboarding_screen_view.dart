import 'dart:ui';

import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/common/text_styles.dart';
import 'package:bestie/app/data/constants/image_constants.dart';
import 'package:bestie/app/data/constants/string_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../routes/app_pages.dart';
import '../controllers/onboarding_screen_controller.dart';

class OnboardingScreenView extends GetView<OnboardingScreenController> {
  const OnboardingScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              ImageConstants.imgGirl,
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
              child: Container(
                color: Colors.black.withOpacity(0),
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              color: const Color(0xff083026).withOpacity(0.7),
            ),
          ),

          Padding(
            padding: EdgeInsets.only(top: 125.px),
            child: Align(
              alignment: Alignment.topCenter,
              child: CommonWidgets.appIcons(
                assetName: ImageConstants.imgSplash,
                width: ResponsiveSize.widthPercentage(context, 40),
                height: ResponsiveSize.heightPercentage(context, 8),
              ),
            ),
          ),

          Positioned(
            bottom: 250.px,
            left: 24.px,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonWidgets.appIcons(
                  assetName: ImageConstants.imgWelcomeTag,
                  width: ResponsiveSize.widthPercentage(context, 70),
                  height: ResponsiveSize.heightPercentage(context, 4),
                ),
                SizedBox(height: 20.px),
                Text(
                  "Practice real-life conversations with an\nintelligent AI tutor.",
                  style: MyTextStyle.whiteBold16,
                ),
              ],
            ),
          ),
          Positioned(
            left: 24.px,
            right: 24.px,
            bottom: 50.px,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: CommonWidgets.commonElevatedButton(
                    height: 60.px,
                    onPressed: () {
                      Get.toNamed(Routes.SIGN_UP_SCREEN);
                    },
                    border: Border.all(color: primaryColor, width: 2.px),
                    borderRadius: 60.px.toDouble(),
                    buttonColor: Colors.transparent,
                    child: Text(StringConstants.signUp,
                        style: MyTextStyle.whiteBold16.copyWith(
                            fontFamily: 'poppinsBold', color: primaryColor)),
                  ),
                ),
                SizedBox(width: 20.px),
                Expanded(
                  child: CommonWidgets.commonElevatedButton(
                    height: 60.px,
                    borderRadius: 60.px.toDouble(),
                    onPressed: () {
                      Get.toNamed(Routes.LOGIN_SCREEN);
                    },
                    child: Text(StringConstants.logIn,
                        style: MyTextStyle.blackBold16
                            .copyWith(fontFamily: 'poppinsBold')),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
