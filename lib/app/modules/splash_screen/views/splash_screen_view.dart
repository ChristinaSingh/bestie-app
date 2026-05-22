import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/common/common_widgets.dart';
import 'package:bestie/app/common/responsive_size.dart';
import 'package:bestie/app/data/constants/icons_constant.dart';
import 'package:bestie/app/data/constants/image_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../controllers/splash_screen_controller.dart';

class SplashScreenView extends GetView<SplashScreenController> {
  const SplashScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: primary3Color,
        body: Obx(
              () {
            controller.count.value;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 1000),
                  curve: Curves.easeInOut,
                  height: controller.animate.value ? 120.px : 60.px,
                  width: controller.animate.value ? 200.px : 150.px,
                  child: Center(
                      child: CommonWidgets.appIcons(
                        assetName: IconConstants.icLogoBlackHorizontal,
                        width: ResponsiveSize.widthPercentage(context, 50),
                        height: ResponsiveSize.heightPercentage(context, 8),
                      )),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 1000),
                  height: controller.animate.value ? 60.px : 30.px,
                ),
              ],
            );
          },
        ));
  }
}
