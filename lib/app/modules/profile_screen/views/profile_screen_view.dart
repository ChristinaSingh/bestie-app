import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/data/constants/icons_constant.dart';
import 'package:bestie/app/data/constants/image_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/profile_screen_controller.dart';

class ProfileScreenView extends GetView<ProfileScreenController> {
  const ProfileScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: _buildAppBar(context),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.0.px, vertical: 24.px),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30.px),
            Text(StringConstants.profile,
                style: MyTextStyle.whiteStyle18
                    .copyWith(fontSize: 22.px, fontWeight: FontWeight.w500)),
            SizedBox(height: 20.px),
            _buildListTile(

              IconConstants.icUserProfile,
              StringConstants.profile,
              controller.goToProfile,
            ),
            _buildListTile(
              IconConstants.icChangePassword,
              StringConstants.changePassword,
              controller.goToChangePassword,
            ),
            _buildListTile(
              IconConstants.icHelp,
              StringConstants.helpCenter,
              controller.goToHelpCenter,
            ),
            _buildListTile(
              IconConstants.icPrivacyPolicy,
              StringConstants.privacyPolicy,
              controller.goToPrivacyPolicy,
            ),
            _buildListTile(
              IconConstants.icLogOut,
              StringConstants.logOut,
              controller.logout,
            ),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar(context) {
    return AppBar(
      toolbarHeight: 75,
      backgroundColor: Colors.black,
      elevation: 0,
      title: Padding(
        padding: const EdgeInsets.only(top: 8.0),
        child: SizedBox(
          height: 55.px,
          child: Image.asset(
            ImageConstants.imgSplash,
            width: ResponsiveSize.widthPercentage(context, 35),
            height: ResponsiveSize.heightPercentage(context, 6),
          ),
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildListTile(String image, String label, VoidCallback onTap) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 8),
      leading: CircleAvatar(
        backgroundColor: secondaryColor,
        child: SvgPicture.asset(
          image,
        ),
      ),
      title: Text(label, style: const TextStyle(color: Colors.white)),
      trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white),
      onTap: onTap,
    );
  }
}
