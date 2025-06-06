import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/common/common_widgets.dart';
import 'package:bestie/app/data/constants/icons_constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../common/app_bar.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/edit_profile_screen_controller.dart';

class EditProfileScreenView extends GetView<EditProfileScreenController> {
  const EditProfileScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: buildAppBar(context),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.0.px, vertical: 24.px),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 30.px),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  StringConstants.editProfile,
                  style: MyTextStyle.whiteStyle18
                      .copyWith(fontSize: 22.px, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            SizedBox(height: 20.px),
            SizedBox(
              height: 110,
              width: 110,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    padding: EdgeInsets.all(5.px),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: primaryColor, // Outer ring color
                    ),
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      backgroundImage: AssetImage(ImageConstants.imgBoy),
                    ),
                  ),
                  Positioned(
                    right: 10,
                    bottom: 0,
                    child: Container(
                      width: 35.px,
                      height: 35.px,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: primaryColor,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          )
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(6.px),
                        child: CommonWidgets.appIconsSvg(
                          assetName: IconConstants.icEdit,
                          width: 16.px, // or 18.px
                          height: 16.px,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 35.px),
            Column(
              children: [
                TextField(
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Giana Philips',
                    hintStyle: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w400),
                    filled: true,
                    fillColor: Color(0xff707070),
                    contentPadding: EdgeInsets.all(18.px),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(60.px),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 20.px),
                TextField(
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: '85608-78906',
                    hintStyle: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w400),
                    filled: true,
                    fillColor: Color(0xff707070),
                    contentPadding: EdgeInsets.all(18.px),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(60.px),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 20.px),
                TextField(
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'gianaPhilips@gmail.com',
                    hintStyle: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w400),
                    filled: true,
                    fillColor: Color(0xff707070),
                    contentPadding: EdgeInsets.all(18.px),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(60.px),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
