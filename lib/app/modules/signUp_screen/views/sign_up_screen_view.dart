import 'dart:ui';
import 'package:bestie/app/common/progress_bar.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
        body: Obx(
          () {
            controller.count.value;
            return ProgressBar(
              inAsyncCall: controller.inAsyncCall.value,
              child: Stack(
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
                  // Content
                  Positioned.fill(
                    child: SafeArea(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.px),
                        child: SingleChildScrollView(
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.manual,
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
                                    assetName: ImageConstants.imgNewSplash,
                                    width: ResponsiveSize.widthPercentage(
                                        context, 40),
                                    height: ResponsiveSize.heightPercentage(
                                        context, 7),
                                  ),
                                ),
                                SizedBox(height: 35.px),
                                Text(
                                  StringConstants.createAccount,
                                  style: MyTextStyle.whiteStyle18.copyWith(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 20),
                                ),
                                SizedBox(height: 5.px),
                                Text(
                                  StringConstants.fillYourInformation,
                                  style: MyTextStyle.whiteStyle14.copyWith(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 20),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 25.px),

                                CommonWidgets.commonTextFieldForLoginSignUP(
                                  focusNode: controller.focusName,
                                  controller: controller.nameController,
                                  isCard: controller.isName.value,
                                  filled: false,
                                  keyboardType: TextInputType.name,
                                  textCapitalization: TextCapitalization.words,
                                  fillColor: Colors.white.withOpacity(0.2),
                                  contentPadding:
                                      const EdgeInsets.only(bottom: 10),
                                  prefixIcon: SvgPicture.asset(
                                    IconConstants.icUser,
                                    height: 20,
                                    width: 20,
                                    color: newPrimaryColor,
                                  ),
                                  hintText: StringConstants.name,
                                  hintStyle: TextStyle(
                                    color: newPrimaryColor,
                                    fontSize: 16.px,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),

                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      margin: EdgeInsets.only(
                                          top: 10.px, right: 8.px),
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 10.px, vertical: 3.px),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.2),
                                        borderRadius:
                                            BorderRadius.circular(15.px),
                                        border: Border.all(
                                          color: controller.isMobile.value
                                              ? primaryColor
                                              : textColorLite,
                                          width: 2.px,
                                        ),
                                      ),
                                      child: CommonWidgets.countryCodePicker(
                                        initialSelection: controller
                                            .selectedCountryIsoCode.value,
                                        textStyle: TextStyle(
                                          color: newPrimaryColor,
                                          fontSize: 14.px,
                                          fontWeight: FontWeight.w700,
                                        ),
                                        dialogTextStyle: TextStyle(
                                          color: textColor,
                                          fontSize: 15.px,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        searchStyle: TextStyle(
                                          color: textColor,
                                          fontSize: 14.px,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        dialogBackgroundColor: whiteColor,
                                        showFlagMain: true,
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
                                        focusNode: controller.focusMobile,
                                        controller: controller.mobileController,
                                        isCard: controller.isMobile.value,
                                        filled: false,
                                        maxLength: 15,
                                        keyboardType: TextInputType.phone,
                                        inputFormatters: [
                                          FilteringTextInputFormatter.digitsOnly
                                        ],
                                        fillColor:
                                            Colors.white.withOpacity(0.2),
                                        contentPadding:
                                            const EdgeInsets.only(bottom: 10),
                                        prefixIcon: SvgPicture.asset(
                                          IconConstants.icMobile,
                                          height: 20,
                                          width: 20,
                                          color: newPrimaryColor,
                                        ),
                                        hintText: StringConstants.phoneNo,
                                        hintStyle: TextStyle(
                                          color: newPrimaryColor,
                                          fontSize: 16.px,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                /// Email Field
                                CommonWidgets.commonTextFieldForLoginSignUP(
                                  focusNode: controller.focusEmail,
                                  controller: controller.emailController,
                                  isCard: controller.isEmail.value,
                                  filled: false,
                                  keyboardType: TextInputType.emailAddress,
                                  fillColor: Colors.white.withOpacity(0.2),
                                  contentPadding:
                                      const EdgeInsets.only(bottom: 10),
                                  prefixIcon: SvgPicture.asset(
                                    IconConstants.icEmail,
                                    height: 20,
                                    color: newPrimaryColor,
                                    width: 20,
                                  ),
                                  hintText: StringConstants.emailAddress,
                                  hintStyle: TextStyle(
                                    color: newPrimaryColor,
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
                                  obscureText:
                                      controller.isPasswordObscured.value,
                                  keyboardType: TextInputType.visiblePassword,
                                  fillColor: Colors.white.withOpacity(0.2),
                                  contentPadding:
                                      const EdgeInsets.only(bottom: 10),
                                  prefixIcon: SvgPicture.asset(
                                    IconConstants.icPassword,
                                    height: 20,
                                    color: newPrimaryColor,
                                    width: 20,
                                  ),
                                  hintText: StringConstants.password,
                                  hintStyle: TextStyle(
                                    color: newPrimaryColor,
                                    fontSize: 16.px,
                                    fontWeight: FontWeight.w500,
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

                                SizedBox(height: 10.px),

                                CommonWidgets.commonElevatedButton(
                                  onPressed: () async {
                                    await controller.goToGenderScreen(context);
                                  },
                                  borderRadius: 20.px,
                                  buttonColor: newPrimaryColor,
                                  child: Text(
                                    StringConstants.next,
                                    style: MyTextStyle.blackBold20.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),

                                SizedBox(height: 70.px),

                                Center(
                                  child: Wrap(
                                    children: [
                                      Text(
                                        StringConstants.alreadyHaveAccount,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16.px,
                                          fontFamily: "monolithRegular",
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          Get.back();
                                        },
                                        child: Text(
                                          StringConstants.signIn,
                                          style: TextStyle(
                                            color: newPrimaryColor,
                                            fontSize: 20.px,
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
              ),
            );
          },
        ));
  }
}
