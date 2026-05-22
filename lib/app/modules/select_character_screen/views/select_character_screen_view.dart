import 'dart:ui';
import 'package:bestie/app/common/colors.dart';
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
import '../controllers/select_character_screen_controller.dart';

class SelectCharacterScreenView
    extends GetView<SelectCharacterScreenController> {
  const SelectCharacterScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Obx(() {
        controller.count.value;
        return ProgressBar(
          inAsyncCall: controller.inAsyncCall.value,
          child: Stack(
            children: [
              // Background Image
              Positioned.fill(
                child: Image.asset(
                  ImageConstants.imgBoy,
                  fit: BoxFit.cover,
                ),
              ),

              // Blur Effect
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
                      // Logo & Back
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

                      // Headings
                      Text(
                        StringConstants.selectYourCharacter,
                        textAlign: TextAlign.center,
                        style: MyTextStyle.whiteStyle20.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 20.px,
                        ),
                      ),
                      SizedBox(height: 10.px),
                      Text(
                        StringConstants.selectCharacterLongText,
                        style: MyTextStyle.whiteStyle14,
                        textAlign: TextAlign.center,
                      ),

                      const Spacer(),

                      // Male / Female Avatars
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Male
                          GestureDetector(
                            onTap: () => controller.selectGender('male'),
                            child: Obx(() {
                              bool isSelected =
                                  controller.selectedGender.value == 'male';
                              return Container(
                                width: 150.px,
                                height: 150.px,
                                decoration: BoxDecoration(
                                  color: whiteColor,
                                  shape: BoxShape.circle,
                                  border: isSelected
                                      ? Border.all(
                                          width: 5.px, color: newPrimaryColor)
                                      : null,
                                ),
                                child: ClipOval(
                                  child: Image.asset(
                                    ImageConstants.imgMale,
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                    height: double.infinity,
                                  ),
                                ),
                              );
                            }),
                          ),

                          // Female
                          GestureDetector(
                            onTap: () => controller.selectGender('female'),
                            child: Obx(() {
                              bool isSelected =
                                  controller.selectedGender.value == 'female';
                              return Container(
                                width: 150.px,
                                height: 150.px,
                                decoration: BoxDecoration(
                                  color: whiteColor,
                                  shape: BoxShape.circle,
                                  border: isSelected
                                      ? Border.all(
                                          width: 5.px, color: primaryColor)
                                      : null,
                                ),
                                child: ClipOval(
                                  child: Image.asset(
                                    ImageConstants.imgFemale,
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                    height: double.infinity,
                                  ),
                                ),
                              );
                            }),
                          ),
                        ],
                      ),

                      const Spacer(),

                      // Save & Go to next
                      CommonWidgets.commonElevatedButton(
                        onPressed: controller.registerAndContinue,
                        borderRadius: 30.px,
                        child: Text(
                          StringConstants.next,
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
          ),
        );
      }),
    );
  }
}
