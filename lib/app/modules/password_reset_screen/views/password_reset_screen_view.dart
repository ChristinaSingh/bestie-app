import 'dart:ui';

import 'package:bestie/app/common/progress_bar.dart';
import 'package:bestie/app/data/constants/icons_constant.dart';
import 'package:bestie/app/data/constants/string_constants.dart';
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
import '../controllers/password_reset_screen_controller.dart';

class PasswordResetScreenView extends GetView<PasswordResetScreenController> {
  const PasswordResetScreenView({super.key});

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
                          const Color(0xFF0a2830).withOpacity(0.24),
                          const Color(0xFF0a2830).withOpacity(0.87),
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
                            SizedBox(height: 20.px),
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: Get.back,
                                  child: CommonWidgets.appIconsSvg(
                                    assetName: IconConstants.icBack,
                                    width: 32.px,
                                    height: 32.px,
                                  ),
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: Alignment.center,
                                    child: CommonWidgets.appIcons(
                                      assetName: ImageConstants.imgNewSplash,
                                      width: ResponsiveSize.widthPercentage(
                                          context, 40),
                                      height: ResponsiveSize.heightPercentage(
                                          context, 7),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 32.px),
                              ],
                            ),
                            SizedBox(height: 35.px),
                            Text(
                              StringConstants.passwordRest,
                              textAlign: TextAlign.center,
                              style: MyTextStyle.whiteStyle20.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 22,
                              ),
                            ),
                            SizedBox(height: 8.px),
                            Text(
                              'Enter your phone or email to get OTP.',
                              style: MyTextStyle.whiteStyle14.copyWith(
                                fontSize: 16.px,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 48.px),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin:
                                      EdgeInsets.only(top: 10.px, right: 8.px),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10.px, vertical: 3.px),
                                  decoration: BoxDecoration(
                                    color: primaryColor.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(15.px),
                                    border: Border.all(
                                      color: controller.isIdentifier.value
                                          ? primaryColor
                                          : textColorLite,
                                      width: 2.px,
                                    ),
                                  ),
                                  child: CommonWidgets.countryCodePicker(
                                    initialSelection:
                                        controller.selectedCountryIsoCode.value,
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
                                    focusNode: controller.focusIdentifier,
                                    controller: controller.identifierController,
                                    isCard: controller.isIdentifier.value,
                                    filled: false,
                                    keyboardType: TextInputType.text,
                                    fillColor: primaryColor.withOpacity(0.2),
                                    contentPadding: const EdgeInsets.only(
                                      bottom: 10,
                                    ),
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
                              padding: EdgeInsets.only(top: 2.px, bottom: 2.px),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'Country code is used for phone reset.',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12.px,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 22.px),
                            CommonWidgets.commonElevatedButton(
                              onPressed: () {
                                controller.clickOnPasswordReset(context);
                              },
                              borderRadius: 20.px,
                              buttonColor: newPrimaryColor,
                              child: Text(
                                StringConstants.submit,
                                style: MyTextStyle.blackBold20.copyWith(
                                  fontWeight: FontWeight.w700,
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
      ),
    );
  }
}
