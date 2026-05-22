import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/understand_native_speaker_screen_controller.dart';

class UnderstandNativeSpeakerScreenView
    extends GetView<UnderstandNativeSpeakerScreenController> {
  const UnderstandNativeSpeakerScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Obx(() {
        return Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: Image.asset(
                ImageConstants.imgBoy, // Replace with your relevant image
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
              child: Container(color: const Color(0xff083026).withOpacity(0.7)),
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
                    SizedBox(height: 30.px),
                    // Question
                    Text(
                      StringConstants.understandNativeSpeakerQuestion, // Add a constant in string_constants.dart
                      textAlign: TextAlign.center,
                      style: MyTextStyle.whiteStyle20.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 24.px,
                      ),
                    ),
                    SizedBox(height: 20.px),
                    Text(
                      "Do you agree with this statement?", // Add a constant in string_constants.dart
                      textAlign: TextAlign.center,
                      style: MyTextStyle.whiteStyle20.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 16.px,
                      ),
                    ),
                    // Emoji Row
                    Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: List.generate(
                          controller.emojis.length, (index) {
                        final emoji = controller.emojis[index];
                        return GestureDetector(
                          onTap: () => controller.selectEmoji(index),
                          child: Container(
                            width: 64.px,
                            height: 64.px,
                            decoration: BoxDecoration(
                              color: controller.selectedEmoji.value == index
                                  ? Colors.cyan
                                  : Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(16.px),
                            ),
                            child: Center(
                              child: Text(
                                emoji,
                                style: TextStyle(fontSize: 28.px),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                    SizedBox(height: 37.px),
                    // Continue Button
                    CommonWidgets.commonElevatedButton(
                      onPressed: () => controller.onContinue(),
                      borderRadius: 30.px,
                      child: Text(
                        StringConstants.continueButton,
                        style: MyTextStyle.titleStyleCustom(
                          17,
                          FontWeight.w400,
                          const Color(0xff000000),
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
