import 'dart:ui';

import 'package:bestie/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/otp_screen_controller.dart';

class OtpScreenView extends GetView<OtpScreenController> {
  const OtpScreenView({super.key});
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
                      StringConstants.checkMail,
                      textAlign: TextAlign.center,
                      style: MyTextStyle.whiteStyle20
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 10.px),
                    Text(
                      StringConstants.enterOtp,
                      style: MyTextStyle.whiteStyle14,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      height: 50.px,
                    ),
                    CommonWidgets.commonOtpView(
                      width: 64.px,
                      height: 64.px,
                    ),
                    const Spacer(),
                    CommonWidgets.commonElevatedButton(
                      onPressed: () {
                        Get.toNamed(Routes.NEW_PASSWORD_SCREEN);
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
