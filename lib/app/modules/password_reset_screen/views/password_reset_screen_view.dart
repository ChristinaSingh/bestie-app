import 'dart:ui';
import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/data/constants/string_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/image_constants.dart';
import '../controllers/password_reset_screen_controller.dart';

class PasswordResetScreenView extends GetView<PasswordResetScreenController> {
  const PasswordResetScreenView({super.key});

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
                      StringConstants.passwordRest,
                      style: MyTextStyle.whiteStyle20
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 10.px),
                    Text(
                      StringConstants.passwordResetLongText,
                      style: MyTextStyle.whiteStyle14,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 36.px),
                    _buildInputTile(
                      isSelected: controller.selectedOption.value == 1,
                      icon: IconConstants.icSms,
                      label: 'SMS',
                      controller: controller.phoneController,
                      hint: '+91 81234*****',
                      keyboardType: TextInputType.phone,
                      onTap: () => controller.selectedOption.value = 1,
                    ),

                    SizedBox(height: 15.px),

                    _buildInputTile(
                      isSelected: controller.selectedOption.value == 2,
                      icon: IconConstants.icEmailVerification,
                      label: 'Email',
                      controller: controller.emailController,
                      hint: 'example@gmail.com',
                      keyboardType: TextInputType.emailAddress,
                      onTap: () => controller.selectedOption.value = 2,
                    ),
                    const Spacer(),
                    CommonWidgets.commonElevatedButton(
                      onPressed: controller.submit,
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

  Widget _buildInputTile({
    required String icon,
    required String label,
    required TextEditingController controller,
    required String hint,
    required bool isSelected,
    TextInputType keyboardType = TextInputType.text,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.px),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16.px, vertical: 12.px),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12.px),
          border: Border.all(
            color: isSelected ? primaryColor : Color(0xffF4F4F4),
            width: 2,
          ),
        ),
        child: Row(
          children: [
            CommonWidgets.appIconsSvg(
                assetName: icon, height: 75.px, width: 75.px),
            SizedBox(width: 12.px),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: MyTextStyle.whiteStyle20.copyWith(
                          color: Color(0xffFFECAC),
                          fontWeight: FontWeight.w500)),
                  TextField(
                    onTap: onTap,
                    controller: controller,
                    keyboardType: keyboardType,
                    style: MyTextStyle.whiteStyle14,
                    cursorColor: Colors.white,
                    decoration: InputDecoration(
                      hintText: hint,
                      hintStyle: MyTextStyle.whiteStyle12
                          .copyWith(color: Colors.white60),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
