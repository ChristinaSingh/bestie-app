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
import '../controllers/motivated_screen_controller.dart';

class MotivatedScreenView extends GetView<MotivatedScreenController> {
  const MotivatedScreenView({super.key});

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
                    SizedBox(height: 38.px),
                    Obx(() => Center(
                          child: Text(
                            "${controller.currentStep.value}/${controller.totalSteps}",
                            style: TextStyle(
                              fontSize: 18.px,
                              fontWeight: FontWeight.w600,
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
                                  primaryColor), // blue
                            ),
                          ),
                        )),
                    SizedBox(height: 30.px),
                    Text(
                      StringConstants
                          .doYouNeedHelpGettingStartedAndStayingMotivated,
                      textAlign: TextAlign.center,
                      style: MyTextStyle.whiteStyle20.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 24.px,
                      ),
                    ),
                    SizedBox(height: 20.px),
                    Spacer(),
                    Obx(() => Row(
                          children: List.generate(
                            controller.emojis.length,
                            (index) {
                              final emoji = controller.emojis[index];
                              final isSelected =
                                  controller.selectedEmoji.value == index;
                              final isThumb =
                                  emoji['image'] == IconConstants.icEmojiThumb;
                              return Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    controller.selectedEmoji.value = index;
                                  },
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(16.px),
                                    child: BackdropFilter(
                                      filter: ImageFilter.blur(
                                          sigmaX: 12, sigmaY: 12),
                                      child: Container(
                                        height: 80.px,
                                        margin: EdgeInsetsGeometry.symmetric(
                                            horizontal: 5),
                                        padding: EdgeInsets.symmetric(
                                            vertical: 20.px, horizontal: 24.px),
                                        alignment: Alignment.centerLeft,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(16.px),

                                          // 🌫 GLASS BACKGROUND
                                          gradient: LinearGradient(
                                            colors: isSelected
                                                ? [
                                                    primaryColor
                                                        .withOpacity(0.85),
                                                    primaryColor
                                                        .withOpacity(0.65),
                                                  ]
                                                : [
                                                    Colors.white
                                                        .withOpacity(0.15),
                                                    Colors.white
                                                        .withOpacity(0.05),
                                                  ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ),

                                          // ✨ GLASS BORDER
                                          border: Border.all(
                                            color:
                                                Colors.white.withOpacity(0.25),
                                            width: 1.2,
                                          ),

                                          // 💎 SOFT SHADOW (depth ke liye)
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black
                                                  .withOpacity(0.25),
                                              blurRadius: 18,
                                              offset: Offset(0, 8),
                                            ),
                                          ],
                                        ),
                                        child: Center(
                                          child: CommonWidgets.appIcons(
                                            assetName: emoji['image'] ?? '',
                                            width: 24.px,
                                            height: 24.px,
                                            color: (isThumb && isSelected)
                                                ? softWhite
                                                : null,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        )),

                    SizedBox(height: 37.px),
                    CommonWidgets.commonElevatedButton(
                      onPressed: () async {
                        if (controller.selectedEmoji.value < 0) {
                          CommonWidgets.showMyToastMessage(
                              'Please select one option to continue.');
                          return;
                        }
                        final argData = {
                          "making_mistake": controller.makingMistake,
                          "native_speaker": controller.nativeSpeaker,
                          "forgot_words": controller.forgotWords,
                          "practice_words": controller.practiceWords,
                          "learning_style": controller.learningStyle,
                          "currentLevel": controller.currentLevel,
                          "selectionWord": controller.selectionWord,
                          "studyDaily": controller.studyDaily,
                          "stuggle_time": controller.struggleLevel,
                          "motivated": controller
                              .emojis[controller.selectedEmoji.value]['label'],
                          "signUpData": controller.signUpData,
                        };

                        print("argData data : $argData");
                        await OnboardingFlowManager.saveProgress(
                          nextRoute: Routes.LOADER_SCREEN,
                          data: argData,
                        );

                        Get.toNamed(
                          Routes.LOADER_SCREEN,
                          arguments: argData,
                        );
                        // Get.toNamed(Routes.LOADER_SCREEN);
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
