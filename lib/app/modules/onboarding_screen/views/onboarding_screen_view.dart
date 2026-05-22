import 'dart:ui';

import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/common/text_styles.dart';
import 'package:bestie/app/data/constants/image_constants.dart';
import 'package:bestie/app/data/constants/string_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
    return AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Scaffold(
          body: Stack(
            children: [
              // Background Image
              Positioned.fill(
                child: Image.asset(
                  ImageConstants.imgGirl,
                  fit: BoxFit.cover,
                ),
              ),
              // Positioned.fill(
              //   child: BackdropFilter(
              //     filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
              //     child: Container(
              //       color: Colors.black.withOpacity(0),
              //     ),
              //   ),
              // ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFF0a2830).withOpacity(0.24), // top
                        Color(0xFF0a2830).withOpacity(0.87), // bottom
                      ],
                    ),
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.only(top: 125.px),
                child: Align(
                  alignment: Alignment.topCenter,
                  child: CommonWidgets.appIcons(
                    assetName: ImageConstants.imgNewSplash,
                    width: ResponsiveSize.widthPercentage(context, 40),
                    height: ResponsiveSize.heightPercentage(context, 7),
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
                      assetName: ImageConstants.imgWelcomeTagUpdatedet,
                      width: ResponsiveSize.widthPercentage(context, 70),
                      height: ResponsiveSize.heightPercentage(context, 4),
                    ),
                    SizedBox(height: 20.px),
                    Text(
                      "Practice real-life conversations with an\nintelligent AI tutor.",
                      style: MyTextStyle.whiteBold16.copyWith(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.w700),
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
                        border: Border.all(color: newSecondColor, width: 2.px),
                        borderRadius: 60.px.toDouble(),
                        buttonColor: Colors.transparent,
                        child: Text(StringConstants.signUp,
                            style: MyTextStyle.whiteBold16.copyWith(
                                fontFamily: 'monolithBold',
                                fontWeight: FontWeight.w600,
                                color: newSecondColor)),
                      ),
                    ),
                    SizedBox(width: 20.px),
                    Expanded(
                      child: CommonWidgets.commonElevatedButton(
                        height: 60.px,
                        borderRadius: 60.px.toDouble(),
                        buttonColor: newPrimaryColor,
                        onPressed: () {
                          Get.toNamed(Routes.LOGIN_SCREEN);
                        },
                        child: Text(StringConstants.logIn,
                            style: MyTextStyle.blackBold16
                                .copyWith(fontFamily: 'monolithBold',
                              fontWeight: FontWeight.w600,)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ));
  }
}
