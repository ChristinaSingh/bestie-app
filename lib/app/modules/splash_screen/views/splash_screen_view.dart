import 'package:bestie/app/common/common_widgets.dart';
import 'package:bestie/app/common/responsive_size.dart';
import 'package:bestie/app/data/constants/image_constants.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/splash_screen_controller.dart';

class SplashScreenView extends GetView<SplashScreenController> {
  const SplashScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body:  Obx(() {
          controller.count.value ;
          return  Center(
              child: CommonWidgets.appIcons(assetName: ImageConstants.imgSplash ,
                width: ResponsiveSize.widthPercentage(context, 50),
                height:  ResponsiveSize.heightPercentage(context, 10),
              )
          ) ;
        },)

    );
  }
}
