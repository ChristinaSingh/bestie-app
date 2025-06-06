import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/sign_up_screen_controller.dart';

class SignUpScreenView extends GetView<SignUpScreenController> {
  const SignUpScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, // Prevent resizing background
      body:
          Obx(() {
            controller.count.value ;
           return    Stack(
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
                   color: const Color(0xff083026).withOpacity(0.7),
                 ),
               ),
               // Content
               Positioned.fill(
                 child: SafeArea(
                   child: Padding(
                     padding: EdgeInsets.symmetric(horizontal: 24.px),
                     child: SingleChildScrollView(
                       keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.manual,
                       child: Padding(
                         padding: EdgeInsets.only(
                           bottom: MediaQuery.of(context).viewInsets.bottom,
                         ),
                         child: Column(
                           crossAxisAlignment: CrossAxisAlignment.center,
                           children: [
                             SizedBox(height: 75.px),
                             Align(
                               alignment: Alignment.topCenter,
                               child: CommonWidgets.appIcons(
                                 assetName: ImageConstants.imgSplash,
                                 width: ResponsiveSize.widthPercentage(context, 40),
                                 height: ResponsiveSize.heightPercentage(context, 8),
                               ),
                             ),
                             SizedBox(height: 35.px),
                             Text(
                               StringConstants.createAccount,
                               style: MyTextStyle.whiteStyle18.copyWith(
                                 fontWeight: FontWeight.w500,
                               ),
                             ),
                             SizedBox(height: 5.px),
                             Text(
                               StringConstants.fillYourInformation,
                               style: MyTextStyle.whiteStyle14,
                               textAlign: TextAlign.center,
                             ),
                             SizedBox(height: 25.px),

                             /// Name Field
                             CommonWidgets.commonTextFieldForLoginSignUP(
                               focusNode: controller.focusName,
                               controller: controller.nameController,
                               isCard: controller.isName.value,
                               filled: false,
                               fillColor: Colors.white.withOpacity(0.2),
                               contentPadding: const EdgeInsets.only(bottom: 10),
                               prefixIcon: SvgPicture.asset(
                                 IconConstants.icUser,
                                 height: 20,
                                 width: 20,
                               ),
                               hintText: StringConstants.name,
                               hintStyle: TextStyle(
                                 color: const Color(0xffFFECAC),
                                 fontSize: 16.px,
                                 fontWeight: FontWeight.w500,
                               ),
                             ),

                             /// Phone Field
                             CommonWidgets.commonTextFieldForLoginSignUP(
                               focusNode: controller.focusMobile,
                               controller: controller.mobileController,
                               isCard: controller.isMobile.value,
                               filled: false,
                               fillColor: Colors.white.withOpacity(0.2),
                               contentPadding: const EdgeInsets.only(bottom: 10),
                               prefixIcon: SvgPicture.asset(
                                 IconConstants.icMobile,
                                 height: 20,
                                 width: 20,
                               ),
                               hintText: StringConstants.phoneNo,
                               hintStyle: TextStyle(
                                 color: const Color(0xffFFECAC),
                                 fontSize: 16.px,
                                 fontWeight: FontWeight.w500,
                               ),
                             ),

                             /// Email Field
                             CommonWidgets.commonTextFieldForLoginSignUP(
                               focusNode: controller.focusEmail,
                               controller: controller.emailController,
                               isCard: controller.isEmail.value,
                               filled: false,
                               fillColor: Colors.white.withOpacity(0.2),
                               contentPadding: const EdgeInsets.only(bottom: 10),
                               prefixIcon: SvgPicture.asset(
                                 IconConstants.icEmail,
                                 height: 20,
                                 width: 20,
                               ),
                               hintText: StringConstants.emailAddress,
                               hintStyle: TextStyle(
                                 color: const Color(0xffFFECAC),
                                 fontSize: 16.px,
                                 fontWeight: FontWeight.w500,
                               ),
                             ),

                             /// Password Field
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
                               hintText: StringConstants.password,
                               hintStyle: TextStyle(
                                 color: const Color(0xffFFECAC),
                                 fontSize: 16.px,
                                 fontWeight: FontWeight.w500,
                               ),
                             ),

                             SizedBox(height: 10.px),

                             /// Sign Up Button
                             CommonWidgets.commonElevatedButton(
                               onPressed: () {},
                               borderRadius: 20.px,
                               child: Text(
                                 StringConstants.signUp,
                                 style: MyTextStyle.blackBold16.copyWith(
                                   fontWeight: FontWeight.w500,
                                 ),
                               ),
                             ),

                             SizedBox(height: 70.px),

                             /// Already have an account
                             Center(
                               child: Wrap(
                                 children: [
                                   Text(
                                     StringConstants.alreadyHaveAccount,
                                     style: TextStyle(
                                       color: Colors.white,
                                       fontSize: 16.px,
                                     ),
                                   ),
                                   GestureDetector(
                                     onTap: () {
                                       // Navigate to sign-in screen
                                     },
                                     child: Text(
                                       StringConstants.signIn,
                                       style: TextStyle(
                                         color: secondaryColor,
                                         fontSize: 16.px,
                                         fontWeight: FontWeight.bold,
                                       ),
                                     ),
                                   ),
                                 ],
                               ),
                             ),
                           ],
                         ),
                       ),
                     ),
                   ),
                 ),
               ),
             ],
           );
          },)

    );
  }
}
