import 'dart:ui';

import 'package:bestie/app/common/colors.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../../../routes/app_pages.dart';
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
        return Stack(
          children: [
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
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Logo
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: CommonWidgets.appIconsSvg(
                            assetName: IconConstants.icBack,
                            width: 32.px,
                            height: 32.px,
                          ),
                        ),
                        Spacer(),
                        CommonWidgets.appIcons(
                          assetName: ImageConstants.imgSplash,
                          width: ResponsiveSize.widthPercentage(context, 35),
                          height: ResponsiveSize.heightPercentage(context, 6),
                        ),
                        Spacer(),
                      ],
                    ),
                    SizedBox(height: 35.px),
                    Text(
                      StringConstants.selectYourCharacter,
                      textAlign: TextAlign.center,
                      style: MyTextStyle.whiteStyle20
                          .copyWith(fontWeight: FontWeight.w600 ,fontSize: 20.px),
                    ),
                    SizedBox(height: 10.px),
                    Text(
                      StringConstants.selectCharacterLongText,
                      style: MyTextStyle.whiteStyle14,
                      textAlign: TextAlign.center,
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () => controller.selectGender('male'),
                          child: Obx(() {
                            bool isSelected = controller.selectedGender.value == 'male';
                            return Container(
                              width: 150.px,
                              height: 150.px,
                              decoration: BoxDecoration(
                                color: whiteColor,
                                shape: BoxShape.circle,
                                border: isSelected
                                    ? Border.all(width: 5.px, color: primaryColor)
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
                        GestureDetector(
                          onTap: () => controller.selectGender('female'),
                          child: Obx(() {
                            bool isSelected = controller.selectedGender.value == 'female';
                            return Container(
                              width: 150.px,
                              height: 150.px,
                              decoration: BoxDecoration(
                                color: whiteColor,
                                shape: BoxShape.circle,
                                border: isSelected
                                    ? Border.all(width: 5.px, color: primaryColor)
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
                    CommonWidgets.commonElevatedButton(
                      onPressed: () {
                         Get.toNamed(Routes.CHOOSE_LEVEL_SCREEN);
                      },
                      borderRadius: 30.px,
                      child: Text(
                        StringConstants.save,
                        style: MyTextStyle.blackBold16
                            .copyWith(fontWeight: FontWeight.w500),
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
