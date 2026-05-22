// import 'dart:ui';
//
// import 'package:bestie/app/common/colors.dart';
// import 'package:flutter/material.dart';
//
// import 'package:get/get.dart';
// import 'package:responsive_sizer/responsive_sizer.dart';
//
// import '../../../common/common_widgets.dart';
// import '../../../common/responsive_size.dart';
// import '../../../common/text_styles.dart';
// import '../../../data/constants/icons_constant.dart';
// import '../../../data/constants/image_constants.dart';
// import '../../../data/constants/string_constants.dart';
// import '../controllers/loader_screen_controller.dart';
//
// class LoaderScreenView extends GetView<LoaderScreenController> {
//   const LoaderScreenView({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       resizeToAvoidBottomInset: true,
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
//                   children: [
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
//
//                    Column(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Container(
//                           width:150.px,
//                           height:150.px,
//                           alignment:Alignment.center,
//                           decoration:BoxDecoration(
//                             border:Border.all(width:10.px,color:primaryColor),
//                             shape:BoxShape.circle,
//                           ),
//                           child:Text('${controller.progress.value.toInt()}%',
//                           style:MyTextStyle.titleStyle20bb,),
//                         ),
//                       SizedBox(height:10),
//
//                         Text(
//                           StringConstants.analyzingYourPreference,
//                           textAlign: TextAlign.center,
//                           style: MyTextStyle.whiteStyle20.copyWith(
//                             fontWeight: FontWeight.w400,
//                             fontSize: 15.px,
//                           ),
//                         ),
//                         Spacer(),
//
//
//                       ],
//                     ),
//
//
//
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         );
//       }),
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
import '../controllers/loader_screen_controller.dart';

class LoaderScreenView extends GetView<LoaderScreenController> {
  const LoaderScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Obx(() {
        return Stack(
          children: [
            // Background image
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
                    // Header Row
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
                    const Spacer(),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 150.px,
                          height: 150.px,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            border:
                                Border.all(width: 10.px, color: Colors.cyan),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${controller.progress.value.toInt()}%',
                            style: MyTextStyle.titleStyle20bb.copyWith(
                              fontSize: 22.px,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(height: 20.px),
                        Text(
                          StringConstants.analyzingYourPreference,
                          textAlign: TextAlign.center,
                          style: MyTextStyle.whiteStyle20.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 24.px,
                          ),
                        ),
                        SizedBox(height: 10.px),
                      ],
                    ),

                    const Spacer(),
                    // SizedBox(height: 50.px),
                    CommonWidgets.commonElevatedButton(
                      onPressed: () async {
                        if (controller.registeredUserId.value.isEmpty) {
                          CommonWidgets.showMyToastMessage(
                              'Please wait. Setting up your profile...');
                          return;
                        }
                        await OnboardingFlowManager.saveProgress(
                          nextRoute: Routes.THANKSFOR_SHARING_SCREEN,
                          data: controller.thanksScreenArgs,
                        );
                        Get.toNamed(
                          Routes.THANKSFOR_SHARING_SCREEN,
                          arguments: controller.thanksScreenArgs,
                        );
                      },
                      borderRadius: 30.px,
                      child: Text(
                        StringConstants.continueButton,
                        style: MyTextStyle.blackBold20.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(height: 50.px)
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
