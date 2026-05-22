import 'dart:ui';

import 'package:bestie/app/common/colors.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/common_widgets.dart';
import '../../../common/onboarding_flow_manager.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../../../routes/app_pages.dart';
import '../controllers/faster_with_ai_screen_controller.dart';

class FasterWithAiScreenView extends GetView<FasterWithAiScreenController> {
  const FasterWithAiScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Obx(() {
        controller.count.value;
        return Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: Image.asset(
                ImageConstants.imgBoy,
                fit: BoxFit.cover,
              ),
            ),
            // Blur effect
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                child: Container(color: Colors.black.withOpacity(0)),
              ),
            ),
            // Color overlay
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
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.px),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                Get.back();
                              },
                              child: CommonWidgets.appIconsSvg(
                                assetName: IconConstants.icBack,
                                width: 32.px,
                                color: secondaryColorOld,
                                height: 32.px,
                              ),
                            ),
                            Icon(
                              Icons.arrow_back_ios_new,
                              color: primary3Color,
                              size: 14,
                            ),
                          ],
                        ),
                        const Spacer(),
                        CommonWidgets.appIcons(
                          assetName: ImageConstants.imgNewSplash,
                          width: ResponsiveSize.widthPercentage(context, 40),
                          height: ResponsiveSize.heightPercentage(context, 7),
                        ),
                        const Spacer(),
                      ],
                    ),
                    SizedBox(height: 30.px),
                    Text(
                      StringConstants.fasterWithAi,
                      textAlign: TextAlign.center,
                      style: MyTextStyle.whiteStyle20.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 26.px,
                      ),
                    ),
                    SizedBox(height: 39.px),
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 24.px, vertical: 12.px),
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(15.px),
                      ),
                      child: Text(StringConstants.otherApps,
                          style: MyTextStyle.titleStyle16b
                              .copyWith(color: Colors.black)),
                    ),
                    SizedBox(height: 90.px),
                    CommonWidgets.appIcons(
                      assetName: ImageConstants.imgNewGirl,
                      width: double.infinity,
                      height: MediaQuery.of(context).size.height * 0.3,
                    ),
                    Spacer(),
                    CommonWidgets.commonElevatedButton(
                      onPressed: () async {
                        final argData = {
                          "making_mistake": controller.makingMistake,
                          "native_speaker": controller.nativeSpeaker,
                          "forgot_words": controller.forgotWords,
                          "practice_words": controller.practiceWords,
                          "learning_style": controller.learningStyle,
                          "signUpData": controller.signUpData,
                        };

                        print("argData data : $argData");
                        await OnboardingFlowManager.saveProgress(
                          nextRoute: Routes.NO_WORRIES_SCREEN,
                          data: argData,
                        );

                        Get.toNamed(
                          Routes.NO_WORRIES_SCREEN,
                          arguments: argData,
                        );
                      },
                      borderRadius: 30.px,
                      child: Text(
                        StringConstants.continueButton,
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
          ],
        );
      }),
    );
  }
}
