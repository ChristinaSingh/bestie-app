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
import '../controllers/many_english_words_screen_controller.dart';

class ManyEnglishWordsScreenView
    extends GetView<ManyEnglishWordsScreenController> {
  const ManyEnglishWordsScreenView({super.key});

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

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          StringConstants.howManyEnglishWordsDoYouKnow,
                          textAlign: TextAlign.center,
                          style: MyTextStyle.whiteStyle20.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 26.px,
                          ),
                        ),
                        SizedBox(height: 10.px),
                        Text(
                          StringConstants.markTheBeginnerWordsYouKnowWell,
                          textAlign: TextAlign.center,
                          style: MyTextStyle.whiteStyle20.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 20.px,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 30.px),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Obx(() {
                          return Wrap(
                              spacing: 13,
                              runSpacing: 10,
                              children: controller.words.map((word) {
                                final isSelected =
                                    controller.selectedWords.contains(word);
                                return GestureDetector(
                                  onTap: () {
                                    controller.toggleWord(word);
                                  },
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12.px),
                                    child: BackdropFilter(
                                      filter: ImageFilter.blur(
                                          sigmaX: 12, sigmaY: 12),
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 16.px, vertical: 10.px),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(12.px),

                                          // 👇 GLASS BACKGROUND
                                          gradient: LinearGradient(
                                            colors: isSelected
                                                ? [
                                                    primaryColor
                                                        .withOpacity(0.8),
                                                    primaryColor
                                                        .withOpacity(0.9),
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

                                          // 👇 GLASS BORDER
                                          border: Border.all(
                                            color:
                                                Colors.white.withOpacity(0.25),
                                            width: 1.2,
                                          ),
                                        ),
                                        child: Text(
                                          word,
                                          style: MyTextStyle.titleStyle16b
                                              .copyWith(
                                            color: isSelected
                                                ? Colors.black
                                                : Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList());
                        }),
                      ),
                    ),
                    SizedBox(height: 46.px),
                    CommonWidgets.commonElevatedButton(
                      onPressed: () async {
                        if (controller.selectedWords.isEmpty) {
                          CommonWidgets.showMyToastMessage(
                              'Please select at least one word.');
                          return;
                        }
                        final argData = {
                          "making_mistake": controller.makingMistake,
                          "native_speaker": controller.nativeSpeaker,
                          "forgot_words": controller.forgotWords,
                          "practice_words": controller.practiceWords,
                          "learning_style": controller.learningStyle,
                          "currentLevel": controller.currentLevel,
                          "selectionWord": controller.selectedWords.toList(),
                          // 👈 added
                          "signUpData": controller.signUpData,
                        };

                        print("argData data : $argData");
                        await OnboardingFlowManager.saveProgress(
                          nextRoute: Routes.STRUGGLE_LEARNING_SCREEN,
                          data: argData,
                        );

                        Get.toNamed(
                          Routes.STRUGGLE_LEARNING_SCREEN,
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
                    SizedBox(height: 10.px),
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
