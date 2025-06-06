import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../../../routes/app_pages.dart';
import '../controllers/new_password_screen_controller.dart';

class NewPasswordScreenView extends GetView<NewPasswordScreenController> {
  const NewPasswordScreenView({super.key});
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
                      StringConstants.newPassword,
                      textAlign: TextAlign.center,
                      style: MyTextStyle.whiteStyle20
                          .copyWith(fontWeight: FontWeight.w600 , fontSize: 20.px),
                    ),
                    SizedBox(height: 10.px),
                    Text(
                      StringConstants.newPasswordCondition,
                      style: MyTextStyle.whiteStyle14,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      height: 50.px,
                    ),
                    CommonWidgets.commonTextFieldForLoginSignUP(
                      focusNode: controller.focusPassword,
                      controller: controller.passwordController,
                      isCard: controller.isPassword.value,
                      filled: false,
                      fillColor: Colors.white.withOpacity(0.2),
                      contentPadding: const EdgeInsets.only(bottom: 10),
                      prefixIcon: SvgPicture.asset(
                        IconConstants.icPassword,
                        height: 20,
                        width: 20,
                      ),
                      hintText: StringConstants.newPasswordText,
                      hintStyle: TextStyle(
                        color: const Color(0xffFFECAC),
                        fontSize: 16.px,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    CommonWidgets.commonTextFieldForLoginSignUP(
                      focusNode: controller.focuscPassword,
                      controller: controller.cPasswordController,
                      isCard: controller.iscPassword.value,
                      filled: false,
                      fillColor: Colors.white.withOpacity(0.2),
                      contentPadding: const EdgeInsets.only(bottom: 10),
                      prefixIcon: SvgPicture.asset(
                        IconConstants.icPassword,
                        height: 20,
                        width: 20,
                      ),
                      hintText: StringConstants.cPassword,
                      hintStyle: TextStyle(
                        color: const Color(0xffFFECAC),
                        fontSize: 16.px,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    CommonWidgets.commonElevatedButton(
                      onPressed: () {
                        Get.toNamed(Routes.SELECT_CHARACTER_SCREEN);
                      },
                      borderRadius: 30.px,
                      child: Text(
                        StringConstants.submit,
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
