import 'dart:ui';
import 'package:bestie/app/routes/app_pages.dart';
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
import '../controllers/choose_level_screen_controller.dart';

class ChooseLevelScreenView extends GetView<ChooseLevelScreenController> {
  const ChooseLevelScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    // 🔁 Step 1: Retrieve previous form data
    final Map<String, dynamic> formData = Get.arguments;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Obx(() {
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

            // Foreground UI
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.px),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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

                    // Title
                    Text(
                      StringConstants.chooseYourLevel,
                      textAlign: TextAlign.center,
                      style: MyTextStyle.whiteStyle20.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 20.px,
                      ),
                    ),

                    SizedBox(height: 30.px),

                    // Level Selection Options
                    _buildLevelOption("Beginner", controller),
                    SizedBox(height: 16.px),
                    _buildLevelOption("Pre Intermediate", controller),
                    SizedBox(height: 16.px),
                    _buildLevelOption("Intermediate", controller),
                    SizedBox(height: 16.px),
                    _buildLevelOption("Advanced", controller),

                    const Spacer(),

                    // Continue Button
                    CommonWidgets.commonElevatedButton(
                      onPressed: () async {
                        if (controller.selectedLevel.value.trim().isEmpty) {
                          CommonWidgets.showMyToastMessage(
                              'Please choose your level.');
                          return;
                        }
                        formData['learning_level'] =
                            controller.selectedLevel.value;
                        await controller.persistSelectedLevel();
                        await OnboardingFlowManager.saveProgress(
                          nextRoute: Routes.CHOOSE_LEVEL_NEW_SCREEN,
                          data: formData,
                        );

                        print(
                            "formData of CHOOSE_LEVEL_NEW_SCREEN ::: ${formData}");
                        Get.toNamed(
                          // Routes.CHOOSE_LEARNING_GOAL_SCREEN,
                          Routes.CHOOSE_LEVEL_NEW_SCREEN,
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

  Widget _buildLevelOption(
      String title, ChooseLevelScreenController controller) {
    bool isSelected = controller.selectedLevel.value == title;
    return GestureDetector(
      onTap: () => controller.selectLevel(title),
      child: Container(
        height: 80.px,
        padding: EdgeInsets.symmetric(vertical: 16.px),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? primaryColor : primary3Color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(16.px),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 18.px,
            color: isSelected ? Colors.black : Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
