import 'dart:ui';

import 'package:bestie/app/data/constants/icons_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../../../routes/app_pages.dart';
import '../controllers/login_screen_controller.dart';

class LoginScreenView extends GetView<LoginScreenController> {
  const LoginScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: false,
        body: Obx(
          () {
            controller.count.value;
            return Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    ImageConstants.imgBoy,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned.fill(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                    child: Container(color: Colors.black.withOpacity(0)),
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    color: const Color(0xff083026).withOpacity(0.7),
                  ),
                ),
                Positioned.fill(
                  child: SafeArea(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.px),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(height: 75.px),

                            Align(
                              alignment: Alignment.topCenter,
                              child: CommonWidgets.appIcons(
                                assetName: ImageConstants.imgSplash,
                                width:
                                    ResponsiveSize.widthPercentage(context, 40),
                                height:
                                    ResponsiveSize.heightPercentage(context, 8),
                              ),
                            ),

                            SizedBox(height: 35.px),

                            /// Title
                            Text(
                              StringConstants.logIn,
                              style: MyTextStyle.whiteStyle20
                                  .copyWith(fontWeight: FontWeight.w600),
                            ),
                            SizedBox(height: 5.px),
                            Text(StringConstants.enterEmailPassword,
                                style: MyTextStyle.whiteStyle14),
                            SizedBox(height: 50.px),

                            /// Phone or Email Field
                            CommonWidgets.commonTextFieldForLoginSignUP(
                              focusNode: controller.focusEmail,
                              controller: controller.emailController,
                              isCard: controller.isEmail.value,
                              filled: false,
                              fillColor: Colors.white.withOpacity(0.2),
                              contentPadding: EdgeInsets.only(bottom: 10),
                              prefixIcon: SvgPicture.asset(
                                IconConstants.icEmail,
                                height: 20,
                                width: 20,
                              ),
                              hintText: StringConstants.phoneOrEmail,
                              hintStyle: TextStyle(
                                color: Color(0xffFFECAC),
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
                              contentPadding: EdgeInsets.only(bottom: 10),
                              prefixIcon: SvgPicture.asset(
                                IconConstants.icPassword,
                                height: 20,
                                width: 20,
                              ),
                              hintText: StringConstants.password,
                              hintStyle: TextStyle(
                                color: Color(0xffFFECAC),
                                fontSize: 16.px,
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                            /// Forgot password link
                            TextButton(
                              onPressed: () {
                                Get.toNamed(Routes.PASSWORD_RESET_SCREEN);
                              },
                              child: Text(
                                "Forgot your password?",
                                style: TextStyle(
                                  color: primaryColor,
                                  fontSize: 14.px,
                                  decoration: TextDecoration.underline,
                                  decorationColor: primaryColor,
                                ),
                              ),
                            ),

                            SizedBox(height: 20.px),

                            /// Login Button
                            CommonWidgets.commonElevatedButton(
                                onPressed: () {
                                  Get.toNamed(Routes.BOTTON_NAV_BAR);
                                },
                                borderRadius: 20.px,
                                child: Text(StringConstants.logIn,
                                    style: MyTextStyle.blackBold16.copyWith(
                                        fontWeight: FontWeight.w500))),
                            SizedBox(height: 30.px),
                            Center(
                              child: Wrap(
                                children: [
                                  Text(
                                    StringConstants.dontHaveAnAccount,
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 16.px),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      // Get.toNamed(Routes.SIGNUP); // update as needed
                                    },
                                    child: Text(
                                      StringConstants.signUp,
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

                            SizedBox(height: 20.px),

                            /// Divider with OR
                            Row(
                              children: [
                                Expanded(
                                  child: Divider(color: Colors.white),
                                ),
                                Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 8.px),
                                  child: Text("OR",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16.px)),
                                ),
                                Expanded(
                                  child: Divider(color: Colors.white),
                                ),
                              ],
                            ),

                            SizedBox(height: 20.px),

                            /// Google Sign-In
                            InkWell(
                              onTap: () {
                                // Handle Google Sign-In
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 12.px, horizontal: 20.px),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Image.asset(
                                      ImageConstants.imgGoogle,
                                      height: 24,
                                    ),
                                    SizedBox(width: 10),
                                    Text(StringConstants.signInWithGoogle,
                                        style: MyTextStyle.whiteBold16)
                                  ],
                                ),
                              ),
                            ),

                            SizedBox(height: 30.px),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ));
  }
}
