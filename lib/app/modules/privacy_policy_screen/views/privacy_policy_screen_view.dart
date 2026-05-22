import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/app_bar.dart';
import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/privacy_policy_screen_controller.dart';

class PrivacyPolicyScreenView extends GetView<PrivacyPolicyScreenController> {
  const PrivacyPolicyScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softWhiteNEw,
      appBar: buildAppBar(context),
      body:privacyPolicyWidget(controller),

      // SingleChildScrollView(
      //   child: Padding(
      //     padding: EdgeInsets.symmetric(horizontal: 25.0.px, vertical: 24.px),
      //     child: Column(
      //       crossAxisAlignment: CrossAxisAlignment.start,
      //       children: [
      //         SizedBox(height: 30.px),
      //         Row(
      //           mainAxisAlignment: MainAxisAlignment.start,
      //           children: [
      //             Text(
      //               StringConstants.privacyPolicy,
      //               style: MyTextStyle.whiteStyle18
      //                   .copyWith(fontSize: 22.px, fontWeight: FontWeight.w500),
      //             ),
      //           ],
      //         ),
      //         SizedBox(
      //           height: 10.px,
      //         ),
      //         Text(
      //           "This Privacy Policy describes Our policies and procedures on the collection, use and disclosure of Your information when You use the Service and tells You about Your privacy rights and how the law protects You. We use Your Personal data to provide and improve the Service. By using the Service, You agree to the collection and use of information in accordance with this Privacy Policy. This Privacy Policy has been created with the help of the",
      //           style: MyTextStyle.whiteStyle14.copyWith(
      //               fontWeight: FontWeight.w400, color: Color(0xff9796A1)),
      //         ),
      //         SizedBox(
      //           height: 20.px,
      //         ),
      //         Row(
      //           mainAxisAlignment: MainAxisAlignment.start,
      //           children: [
      //             Text(
      //               StringConstants.interpretation,
      //               style: MyTextStyle.whiteStyle18
      //                   .copyWith(fontSize: 22.px, fontWeight: FontWeight.w500),
      //             ),
      //           ],
      //         ),
      //         SizedBox(
      //           height: 10.px,
      //         ),
      //         Text(
      //           "Lorem ipsum dolor sit amet consectetur. Proin urna lorem odio consectetur pharetra nisi sit et. Ut venenatis in id tortor arcu viverra tempor orci felis. Metus urna venenatis accumsan mi id. Molestie ipsum egestas varius mollis tellus neque nec ultrices vel. Integer cursus fermentum nisl pharetra massa id nibh aliquam. Nulla pellentesque diam tellus erat ac consequat a amet scelerisque. Ornare magna consequat ut egestas ridiculus consequat. Dictumst habitasse nunc arcu elit. Massa adipiscing penatibus ut mauris. Nibh porttitor ornare interdum scelerisque eros duis gravida amet sodales. Pellentesque at vehicula mus suspendisse aliquam.",
      //           style: MyTextStyle.whiteStyle14.copyWith(
      //               fontWeight: FontWeight.w400, color: Color(0xff9796A1)),
      //         ),
      //       ],
      //     ),
      //   ),
      // ),
    );
  }
}

Widget privacyPolicyWidget(PrivacyPolicyScreenController controller) {
  return Obx(() {
    if (controller.isLoading.value) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }

    if (controller.policy.value == null) {
      return const Center(
        child: Text(
          "Failed to load privacy policy",
          style: TextStyle(color: Colors.black),
        ),
      );
    }

    final data = controller.policy.value!;

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.0.px, vertical: 24.px),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30.px),

            Text(
              data.heading,
              style: MyTextStyle.whiteStyle18.copyWith(
                fontSize: 22.px,
                color: Colors.black,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 10.px),

            Text(
              data.text,
              style: MyTextStyle.whiteStyle14.copyWith(
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),

            SizedBox(height: 20.px),
          ],
        ),
      ),
    );
  });
}

