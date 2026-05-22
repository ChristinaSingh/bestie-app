import 'dart:ui';

import 'package:bestie/app/common/progress_bar.dart';
import 'package:bestie/app/data/constants/icons_constant.dart';
import 'package:country_code_picker/country_code_picker.dart';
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
            return ProgressBar(
              inAsyncCall: controller.inAsyncCall.value,
              child: Stack(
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
                                  assetName: ImageConstants.imgNewSplash,
                                  width: ResponsiveSize.widthPercentage(
                                      context, 40),
                                  height: ResponsiveSize.heightPercentage(
                                      context, 7),
                                ),
                              ),

                              SizedBox(height: 35.px),

                              /// Title
                              Text(
                                StringConstants.logIn,
                                style: MyTextStyle.whiteStyle20.copyWith(
                                    fontWeight: FontWeight.w700, fontSize: 22),
                              ),
                              SizedBox(height: 5.px),
                              Text(StringConstants.enterEmailPassword,
                                  style: MyTextStyle.whiteStyle14.copyWith(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white)),
                              SizedBox(height: 50.px),

                              /// Phone or Email Field
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: EdgeInsets.only(
                                        top: 10.px, right: 8.px),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 10.px, vertical: 3.px),
                                    decoration: BoxDecoration(
                                      color: primaryColor.withOpacity(0.2),
                                      borderRadius:
                                          BorderRadius.circular(15.px),
                                      border: Border.all(
                                        color: controller.isEmail.value
                                            ? primaryColor
                                            : textColorLite,
                                        width: 2.px,
                                      ),
                                    ),
                                    child: CommonWidgets.countryCodePicker(
                                      initialSelection: controller
                                          .selectedCountryIsoCode.value,
                                      onChanged: (CountryCode code) {
                                        controller.updateCountryCode(
                                          dialCode: code.dialCode,
                                          isoCode: code.code,
                                        );
                                      },
                                    ),
                                  ),
                                  Expanded(
                                    child: CommonWidgets
                                        .commonTextFieldForLoginSignUP(
                                      focusNode: controller.focusEmail,
                                      controller: controller.emailController,
                                      isCard: controller.isEmail.value,
                                      filled: false,
                                      keyboardType: TextInputType.text,
                                      fillColor: primaryColor.withOpacity(0.2),
                                      contentPadding:
                                          EdgeInsets.only(bottom: 10),
                                      prefixIcon: SvgPicture.asset(
                                        IconConstants.icEmail,
                                        height: 20,
                                        width: 20,
                                      ),
                                      hintText: StringConstants.phoneOrEmail,
                                      hintStyle: TextStyle(
                                        color: newPrimaryColor,
                                        fontSize: 16.px,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding:
                                    EdgeInsets.only(top: 2.px, bottom: 2.px),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    'Country code is used for phone login.',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12.px,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),

                              /// Password Field
                              CommonWidgets.commonTextFieldForLoginSignUP(
                                focusNode: controller.focusPassword,
                                controller: controller.passwordController,
                                isCard: controller.isPassword.value,
                                filled: false,
                                obscureText:
                                    controller.isPasswordObscured.value,
                                keyboardType: TextInputType.visiblePassword,
                                fillColor: primaryColor.withOpacity(0.2),
                                contentPadding: EdgeInsets.only(bottom: 10),
                                prefixIcon: SvgPicture.asset(
                                  IconConstants.icPassword,
                                  height: 20,
                                  width: 20,
                                ),
                                hintText: StringConstants.password,
                                hintStyle: TextStyle(
                                  color: newPrimaryColor,
                                  fontSize: 16.px,
                                  fontWeight: FontWeight.w700,
                                ),
                                suffixIcon: IconButton(
                                  onPressed:
                                      controller.togglePasswordVisibility,
                                  icon: Icon(
                                    controller.isPasswordObscured.value
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    color: newPrimaryColor,
                                    size: 20.px,
                                  ),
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
                                    color: newPrimaryColor,
                                    fontSize: 14.px,
                                    decoration: TextDecoration.underline,
                                    decorationColor: newPrimaryColor,
                                  ),
                                ),
                              ),

                              SizedBox(height: 20.px),
                              CommonWidgets.commonElevatedButton(
                                onPressed: () {
                                  controller.clickOnLogin(context);
                                },
                                borderRadius: 20.px,
                                buttonColor: newPrimaryColor,
                                child: Text(
                                  StringConstants.logIn,
                                  style: MyTextStyle.blackBold20.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              SizedBox(height: 30.px),
                              Center(
                                child: Wrap(
                                  children: [
                                    Text(
                                      StringConstants.dontHaveAnAccount,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 17.px,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        Get.toNamed(Routes
                                            .SIGN_UP_SCREEN); // update as needed
                                      },
                                      child: Text(
                                        StringConstants.signUp,
                                        style: TextStyle(
                                          color: newPrimaryColor,
                                          fontSize: 18.px,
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
                                            fontWeight: FontWeight.w700,
                                            fontSize: 20.px)),
                                  ),
                                  Expanded(
                                    child: Divider(color: Colors.white),
                                  ),
                                ],
                              ),

                              SizedBox(height: 20.px),

                              /// Google Sign-In (Firebase + backend social-login)
                              InkWell(
                                onTap: () {
                                  controller.clickOnGoogleSignIn();
                                },
                                borderRadius: BorderRadius.circular(18.px),
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 12.px, horizontal: 18.px),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.12),
                                    borderRadius: BorderRadius.circular(18.px),
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.25),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.asset(
                                        ImageConstants.imgGoogle,
                                        height: 24,
                                      ),
                                      SizedBox(width: 10.px),
                                      Text(
                                        StringConstants.signInWithGoogle,
                                        style: MyTextStyle.whiteBold16.copyWith(
                                          fontSize: 17.px,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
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
              ),
            );
          },
        ));
  }
}
