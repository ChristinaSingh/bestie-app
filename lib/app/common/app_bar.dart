import 'package:bestie/app/common/responsive_size.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../data/constants/icons_constant.dart';
import '../data/constants/image_constants.dart';
import 'common_widgets.dart';

AppBar buildAppBar(BuildContext context) {
  return AppBar(
    backgroundColor: Colors.black,
    elevation: 0,
    automaticallyImplyLeading: false, // Disable default back icon
    title: Row(
      children: [
        GestureDetector(
          onTap: () {
            Get.back();
          },
          child: CommonWidgets.appIconsSvg(
            assetName: IconConstants.icBack,
            width: 32.px,
            height: 32.px,
          ),
        ),
        Spacer(),
        Image.asset(
          ImageConstants.imgSplash,
          width: ResponsiveSize.widthPercentage(context, 35),
          height: ResponsiveSize.heightPercentage(context, 6),
        ),
        Spacer(),
      ],
    ),
    centerTitle: true,
  );
}
