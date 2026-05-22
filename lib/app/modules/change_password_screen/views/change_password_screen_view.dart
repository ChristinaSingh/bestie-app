import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/app_bar.dart';
import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/change_password_screen_controller.dart';

class ChangePasswordScreenView extends GetView<ChangePasswordScreenController> {
  const ChangePasswordScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softWhiteNEw,
      appBar: buildAppBar(context),
      resizeToAvoidBottomInset: true,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.0.px, vertical: 24.px),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 30.px),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    StringConstants.changePassword,
                    style: MyTextStyle.whiteStyle18.copyWith(
                        fontSize: 22.px,
                        fontWeight: FontWeight.w700,
                        color: Colors.black),
                  ),
                ],
              ),
              SizedBox(height: 20.px),
              Text(
                "Please put your email to Change your password",
                style: MyTextStyle.whiteStyle16.copyWith(
                    fontSize: 16.px,
                    fontWeight: FontWeight.w600,
                    color: Colors.black),
              ),
              SizedBox(height: 35.px),
              TextField(
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
                decoration: InputDecoration(
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: CommonWidgets.appIconsSvg(
                        assetName: IconConstants.icEmail,
                        color: primaryColor,
                        height: 12.px,
                        width: 12.px),
                  ),
                  hintText: 'Email Address',
                  hintStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w300),
                  filled: true,
                  fillColor: Color(0xff707070),
                  contentPadding: EdgeInsets.all(18.px),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20.px),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 50.px),
              SizedBox(
                width: double.maxFinite,
                height: ResponsiveSize.heightPercentage(context, 30),
                child: CommonWidgets.appIcons(
                    assetName: ImageConstants.imgChangePasswordBackground),
              ),
              SizedBox(height: 50.px),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.0.px, vertical: 24.px),
        child: CommonWidgets.commonElevatedButton(
          onPressed: () {},
          borderRadius: 20.px,
          child: Text(
            StringConstants.send,
            style: MyTextStyle.blackBold16.copyWith(
                fontSize: 20, fontWeight: FontWeight.w700, color: Colors.black),
          ),
        ),
      ),
    );
  }
}
