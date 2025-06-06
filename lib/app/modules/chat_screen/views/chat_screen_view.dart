import 'package:bestie/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/chat_screen_controller.dart';

class ChatScreenView extends GetView<ChatScreenController> {
  const ChatScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: _buildAppBar(context),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 24.px,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.px),
            Text(
              StringConstants.message,
              style: MyTextStyle.whiteStyle18.copyWith(
                fontSize: 22.px,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 20.px),
            TextField(
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: CommonWidgets.appIconsSvg(
                    assetName: IconConstants.icSearch,
                    color: primaryColor,
                    height: 12.px,
                    width: 12.px,
                  ),
                ),
                hintText: 'Search here...',
                hintStyle: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
                filled: true,
                fillColor: const Color(0xff707070),
                contentPadding: EdgeInsets.all(18.px),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.px),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            SizedBox(height: 20.px),
            Expanded(
              child: ListView.builder(
                itemCount: 8,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(
                        bottom: 18.px),

                    child: InkWell(
                      onTap: (){
                        Get.toNamed(Routes.USER_CHAT_SCREEN);
                      },
                      child: SizedBox(
                        width: double.infinity,
                        height: 60.px,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              height: 60.px,
                              width: 60.px,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.px),
                                color: const Color(0xff4d4d4d),
                              ),
                              child: Center(
                                child: CommonWidgets.appIconsSvg(
                                  assetName: IconConstants.icUser,
                                ),
                              ),
                            ),
                            SizedBox(width: 12.px),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Marvin McKinney",
                                    style: MyTextStyle.whiteBold16,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(height: 5.px),
                                  Text(
                                    "Nemo enim ipsam voluptatem",
                                    style: MyTextStyle.whiteStyle14,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "2:11",
                                  style: MyTextStyle.whiteBold16,
                                ),
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: primaryColor,
                                  ),
                                  child: Text(
                                    "2",
                                    style: MyTextStyle.whiteBold12
                                        .copyWith(fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      toolbarHeight: 75,
      backgroundColor: Colors.black,
      elevation: 0,
      surfaceTintColor:  Colors.black,
      title: Padding(
        padding: const EdgeInsets.only(top: 8.0),
        child: SizedBox(
          height: 55.px,
          child: Image.asset(
            ImageConstants.imgSplash,
            width: ResponsiveSize.widthPercentage(context, 35),
            height: ResponsiveSize.heightPercentage(context, 6),
            fit: BoxFit.contain,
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
        child: SvgPicture.asset(image),
      ),
      title: Text(label, style: const TextStyle(color: Colors.white)),
      trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white),
      onTap: onTap,
    );
  }
}
