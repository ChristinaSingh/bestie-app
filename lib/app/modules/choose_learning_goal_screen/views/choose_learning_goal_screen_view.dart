import 'dart:ui';
import 'package:bestie/app/common/progress_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/choose_learning_goal_screen_controller.dart';

class ChooseLearningGoalScreenView
    extends GetView<ChooseLearningGoalScreenController> {
  const ChooseLearningGoalScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Obx(() {
        return ProgressBar(
          inAsyncCall: controller.inAsyncCall.value,
          child: Stack(
            children: [
              // Background Image
              Positioned.fill(
                child: Image.asset(
                  ImageConstants.imgBoy, // Set your background image here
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

              // Dark overlay
              Positioned.fill(
                child: Container(
                  color: const Color(0xff083026).withOpacity(0.7),
                ),
              ),

              // Foreground UI
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.px),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Back & Logo Row
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => Get.back(),
                            child: CommonWidgets.appIconsSvg(
                              assetName: IconConstants.icBack,
                              width: 32.px,
                              height: 32.px,
                            ),
                          ),
                          const Spacer(),
                          CommonWidgets.appIcons(
                            assetName: ImageConstants.imgSplash,
                            width: ResponsiveSize.widthPercentage(context, 35),
                            height: ResponsiveSize.heightPercentage(context, 6),
                          ),
                          const Spacer(),
                        ],
                      ),

                      SizedBox(height: 35.px),

                      // Title
                      Text(
                        'What do you want to learn for?',
                        style: MyTextStyle.whiteStyle20.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 20.px,
                        ),
                      ),

                      SizedBox(height: 50.px),

                      // Options
                      _buildGoalOption('Travel', controller),
                      SizedBox(height: 16.px),
                      _buildGoalOption('Business', controller),
                      SizedBox(height: 16.px),
                      _buildGoalOption('Casual', controller),

                      const Spacer(),

                      CommonWidgets.commonElevatedButton(
                        onPressed: () {
                          if (controller.selectedGoal.value.isEmpty) {
                            CommonWidgets.showMyToastMessage(
                                "Please select a learning goal");
                            return;
                          }

                          final Map<String, dynamic> formData = Get.arguments;
                          formData['learning_goal'] =
                              controller.selectedGoal.value;

                          controller.clickOnFinalSignUp(context, formData);
                        },
                        borderRadius: 30.px,
                        child: Text(
                          StringConstants.continueButton,
                          style: MyTextStyle.blackBold16.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      SizedBox(height: 30.px),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildGoalOption(
      String title, ChooseLearningGoalScreenController controller) {
    bool isSelected = controller.selectedGoal.value == title;
    return GestureDetector(
      onTap: () => controller.selectGoal(title),
      child: Container(
        height: 80.px,
        padding: EdgeInsets.symmetric(vertical: 16.px),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.cyanAccent
              : Color(0xffC9A58F).withOpacity(0.3),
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
