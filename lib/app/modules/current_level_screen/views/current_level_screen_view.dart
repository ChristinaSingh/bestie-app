import 'dart:ui';

import 'package:bestie/app/data/apis/api_constants/api_key_constants.dart';
import 'package:bestie/app/data/apis/api_methods/api_methods.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/current_level_screen_controller.dart';

class CurrentLevelScreenView extends GetView<CurrentLevelScreenController> {
  const CurrentLevelScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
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
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.px),
                child: Column(
                  children: [
                    // Top Section (Back & Logo)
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
                    SizedBox(height: 24.px),

                    // Progress
                    Obx(() => Center(
                          child: Text(
                            "${controller.currentStep.value}/${controller.totalSteps}",
                            style: TextStyle(
                              fontSize: 18.px,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        )),
                    SizedBox(height: 7.px),
                    Obx(() => ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: SizedBox(
                            width: 382.px,
                            height: 8.px,
                            child: LinearProgressIndicator(
                              value: controller.currentStep.value /
                                  controller.totalSteps,
                              minHeight: 5,
                              backgroundColor: progressColor,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                primaryColor,
                              ),
                            ),
                          ),
                        )),
                    SizedBox(height: 24.px),

                    // Main Scrollable Section
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              StringConstants.whatsIsYourCurrentLevel,
                              textAlign: TextAlign.center,
                              style: MyTextStyle.whiteStyle20.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 26.px,
                              ),
                            ),
                            SizedBox(height: 23.px),
                            _buildLevelOption(
                                StringConstants.beginner, 0, controller),
                            SizedBox(height: 16.px),
                            _buildLevelOption(
                                StringConstants.preIntermediate, 1, controller),
                            SizedBox(height: 16.px),
                            _buildLevelOption(
                                StringConstants.intermediate, 2, controller),
                            SizedBox(height: 16.px),
                            _buildLevelOption(StringConstants.upperInterMediate,
                                3, controller),
                            SizedBox(height: 16.px),
                            _buildLevelOption(
                                StringConstants.advanced, 4, controller),
                            SizedBox(height: 16.px),
                            _buildLevelOption(
                                StringConstants.notSureTakeAQuickTest,
                                5,
                                controller),
                            SizedBox(height: 50.px),
                          ],
                        ),
                      ),
                    ),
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
      String title, int index, CurrentLevelScreenController controller) {
    bool isSelected = controller.selectedLevel.value == title;

    return GestureDetector(
      onTap: () {
        controller.selectLevel(title);
        controller.navigateToPage(index);
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.px),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            height: 80.px,
            padding: EdgeInsets.symmetric(vertical: 29.px, horizontal: 24.px),
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.px),

              // 🌫 GLASS BACKGROUND
              gradient: LinearGradient(
                colors: isSelected
                    ? [
                        primaryColor.withOpacity(0.85),
                        primaryColor.withOpacity(0.65),
                      ]
                    : [
                        Colors.white.withOpacity(0.15),
                        Colors.white.withOpacity(0.05),
                      ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),

              // ✨ GLASS BORDER
              border: Border.all(
                color: Colors.white.withOpacity(0.25),
                width: 1.2,
              ),

              // 💎 SOFT SHADOW (depth ke liye)
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 18,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 18.px,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.black : Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
