// import 'dart:ui';
//
// import 'package:flutter/material.dart';
//
// import 'package:get/get.dart';
// import 'package:responsive_sizer/responsive_sizer.dart';
//
// import '../../../common/colors.dart';
// import '../../../common/common_widgets.dart';
// import '../../../common/responsive_size.dart';
// import '../../../common/text_styles.dart';
// import '../../../data/constants/icons_constant.dart';
// import '../../../data/constants/image_constants.dart';
// import '../../../data/constants/string_constants.dart';
// import '../controllers/learning_style_screen_controller.dart';
//
// class LearningStyleScreenView extends GetView<LearningStyleScreenController> {
//   const LearningStyleScreenView({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       resizeToAvoidBottomInset: false,
//       body: Obx(() {
//         controller.count.value;
//         return Stack(
//           children: [
//             // Background Image
//             Positioned.fill(
//               child: Image.asset(
//                 ImageConstants.imgBoy,
//                 fit: BoxFit.cover,
//               ),
//             ),
//             // Blur effect
//             Positioned.fill(
//               child: BackdropFilter(
//                 filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
//                 child: Container(color: Colors.black.withOpacity(0)),
//               ),
//             ),
//             // Dark overlay
//             Positioned.fill(
//               child: Container(color: const Color(0xff083026).withOpacity(0.7)),
//             ),
//             SafeArea(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 24.px),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     // Back & Logo
//                     Row(
//                       children: [
//                         GestureDetector(
//                           onTap: () => Get.back(),
//                           child: CommonWidgets.appIconsSvg(
//                             assetName: IconConstants.icBack,
//                             width: 32.px,
//                             height: 32.px,
//                           ),
//                         ),
//                         const Spacer(),
//                         CommonWidgets.appIcons(
//                           assetName: ImageConstants.imgSplash,
//                           width: ResponsiveSize.widthPercentage(context, 35),
//                           height: ResponsiveSize.heightPercentage(context, 6),
//                         ),
//                         const Spacer(),
//                       ],
//                     ),
//                     // SizedBox(height:38.px),
//                     Obx(() => Center(
//                       child: Text(
//                         "${controller.currentStep.value}/${controller.totalSteps}",
//                         style: TextStyle(
//                           fontSize: 12.px,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     )),
//                     SizedBox(height: 7.px),
//                     Obx(() => ClipRRect(
//                       borderRadius: BorderRadius.circular(10),
//                       child: SizedBox(
//                         width: 382.px,
//                         height: 8.px,
//                         child: LinearProgressIndicator(
//                           value: controller.currentStep.value /
//                               controller.totalSteps,
//                           minHeight: 5,
//                           backgroundColor:progressColor,
//                           valueColor: AlwaysStoppedAnimation<Color>(
//                               primaryColor), // blue
//                         ),
//                       ),
//                     )),
//                     SizedBox(height: 30.px),
//                     Text(
//                       StringConstants.whichLearningStyleSuitsYouBest,
//                       textAlign: TextAlign.center,
//                       style: MyTextStyle.whiteStyle20.copyWith(
//                         fontWeight: FontWeight.w400,
//                         fontSize: 26.px,
//                       ),
//                     ),
//
//                     SizedBox(height: 23.px),
//                     _buildLevelOption(StringConstants.conversationDriven, controller),
//                     SizedBox(height: 16.px),
//                     _buildLevelOption(StringConstants.grammarFocused, controller),
//                     SizedBox(height: 16.px),
//                     _buildLevelOption(StringConstants.listeningOriented, controller),
//                     SizedBox(height: 16.px),
//                     _buildLevelOption(StringConstants.writingPracticeLover, controller),
//                     SizedBox(height: 16.px),
//                     _buildLevelOption(StringConstants.balancedApproach, controller),
//                     Spacer(),
//
//
//                     SizedBox(height: 37.px),
//                     // Continue Button
//                     CommonWidgets.commonElevatedButton(
//                       onPressed: () {
//                         // Get.toNamed(Routes.FORGOT_WORDS_QUESTION_SCREEN);
//                       },
//                       borderRadius: 30.px,
//                       child: Text(
//                         StringConstants.continueButton,
//                         style: MyTextStyle.titleStyleCustom(
//                           17,
//                           FontWeight.w400,
//                           const Color(0xff000000),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 30.px),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         );
//       }),
//     );
//   }
//   Widget _buildLevelOption(
//       String title, LearningStyleScreenController controller) {
//     bool isSelected = controller.selectedLevel.value == title;
//     return GestureDetector(
//       onTap: () => controller.selectLevel(title),
//       child: Container(
//         height: 80.px,
//         padding: EdgeInsets.symmetric(vertical: 16.px),
//         alignment: Alignment.center,
//         decoration: BoxDecoration(
//           color: isSelected
//               ? Colors.cyanAccent
//               : const Color(0xffC9A58F).withOpacity(0.3),
//           borderRadius: BorderRadius.circular(16.px),
//         ),
//         child: Text(
//           title,
//           style: TextStyle(
//             fontSize: 18.px,
//             color: isSelected ? Colors.black : Colors.white,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       ),
//     );
//   }
// }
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
import '../controllers/learning_style_screen_controller.dart';

class LearningStyleScreenView extends GetView<LearningStyleScreenController> {
  const LearningStyleScreenView({super.key});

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
                              StringConstants.whichLearningStyleSuitsYouBest,
                              textAlign: TextAlign.center,
                              style: MyTextStyle.whiteStyle20.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 24.px,
                              ),
                            ),
                            SizedBox(height: 23.px),
                            _buildLevelOption(
                                StringConstants.conversationDriven, controller),
                            SizedBox(height: 16.px),
                            _buildLevelOption(
                                StringConstants.grammarFocused, controller),
                            SizedBox(height: 16.px),
                            _buildLevelOption(
                                StringConstants.listeningOriented, controller),
                            SizedBox(height: 16.px),
                            _buildLevelOption(
                                StringConstants.writingPracticeLover,
                                controller),
                            SizedBox(height: 16.px),
                            _buildLevelOption(
                                StringConstants.balancedApproach, controller),
                            SizedBox(height: 50.px),
                          ],
                        ),
                      ),
                    ),

                    // Continue Button (Always visible at bottom)
                    SafeArea(
                      top: false,
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 20.px, top: 10.px),
                        child: CommonWidgets.commonElevatedButton(
                          onPressed: () async {
                            if (controller.selectedLevel.value == "") {
                              CommonWidgets.showMyToastMessage(
                                "Please select a learning style to continue.",
                              );
                            } else {
                              final argData = {
                                "making_mistake": controller.makingMistake,
                                "native_speaker": controller.nativeSpeaker,
                                "forgot_words": controller.forgotWords,
                                "practice_words": controller.practiceWords,
                                "learning_style":
                                    controller.selectedLevel.value,
                                "signUpData": controller.signUpData,
                              };

                              print("argData data : $argData");

                              await OnboardingFlowManager.saveProgress(
                                nextRoute: Routes.FASTER_WITH_AI_SCREEN,
                                data: argData,
                              );
                              Get.toNamed(
                                Routes.FASTER_WITH_AI_SCREEN,
                                arguments: argData,
                              );
                            }
                          },
                          borderRadius: 30.px,
                          child: Text(
                            StringConstants.continueButton,
                            style: MyTextStyle.blackBold20.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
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
      String title, LearningStyleScreenController controller) {
    bool isSelected = controller.selectedLevel.value == title;
    return GestureDetector(
      onTap: () => controller.selectLevel(title),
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
