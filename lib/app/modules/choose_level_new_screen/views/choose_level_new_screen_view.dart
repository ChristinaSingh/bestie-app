import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/onboarding_flow_manager.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../../../routes/app_pages.dart';
import '../controllers/choose_level_new_screen_controller.dart';

class ChooseLevelNewScreenView extends GetView<ChooseLevelNewScreenController> {
  const ChooseLevelNewScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> formData = Get.arguments;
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

            // Foreground UI
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.px),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Back & Logo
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

                    SizedBox(height: 35.px),

                    CommonWidgets.appIcons(
                      assetName: ImageConstants.imgFriend,
                      width: double.maxFinite,
                      height: MediaQuery.sizeOf(context).height * 0.4,
                    ),
                    // Title
                    SizedBox(height: 35.px),
                    Text(
                      StringConstants.yayGladYouAreHere,
                      textAlign: TextAlign.center,
                      style: MyTextStyle.whiteStyle20.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 26.px,
                      ),
                    ),
                    SizedBox(height: 10.px),
                    Text(
                      StringConstants.practice,
                      textAlign: TextAlign.center,
                      style: MyTextStyle.whiteStyle20.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 20.px,
                      ),
                    ),
                    Spacer(),
                    CommonWidgets.commonElevatedButton(
                      onPressed: () async {
                        await OnboardingFlowManager.saveProgress(
                          nextRoute: Routes.MAKING_MISTAKE_SCREEN,
                          data: formData,
                        );
                        print(
                            "formData in choose level new screen view: $formData");
                        Get.toNamed(
                          // Routes.CHOOSE_LEARNING_GOAL_SCREEN,
                          Routes.MAKING_MISTAKE_SCREEN,
                          arguments: formData,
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
