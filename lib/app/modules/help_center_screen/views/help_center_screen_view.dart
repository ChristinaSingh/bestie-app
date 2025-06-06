import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/common/common_widgets.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/help_center_screen_controller.dart';

class HelpCenterScreenView extends GetView<HelpCenterScreenController> {
  const HelpCenterScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Column(
                children: [
                  Container(
                    width: double.maxFinite,
                    padding: EdgeInsets.all(24.px),
                    color: primaryColor,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: IconButton(
                                onPressed: () {
                                  Get.back();
                                },
                                icon: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: whiteColor,
                                ),
                              ),
                            ),
                            Center(
                              child: Text(
                                StringConstants.helpCenter,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Text(
                          StringConstants.howMayIHelpYou,
                          style: MyTextStyle.whiteStyle16,
                        ),
                        SizedBox(
                          height: 20.px,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const TextField(
                            decoration: InputDecoration(
                                icon: Icon(Icons.search),
                                border: InputBorder.none,
                                hintText: 'Search...',
                                hintStyle: TextStyle(color: Color(0xff302D2D))),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30.px),
              // Tab Buttons
              Obx(() {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.px),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _tabButton('FAQ', controller),
                          SizedBox(
                            width: 20.px,
                          ),
                          _tabButton('Contact us', controller),
                        ],
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 30),
              // FAQ List
              Obx(() {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.px),
                  child: Column(
                    children: List.generate(5, (index) {
                      bool isExpanded = controller.expandedIndex.value == index;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              controller.expandedIndex.value =
                                  isExpanded ? -1 : index;
                            },
                            child: Container(
                              margin: EdgeInsets.symmetric(vertical: 8.px),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 16),
                              decoration: BoxDecoration(
                                color: const Color(0xFF013237),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Lorem ipsum dolor sit amet?',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  CommonWidgets.appIconsSvg(
                                      assetName: isExpanded
                                          ? IconConstants.icExpanded
                                          : IconConstants.icNormal,
                                      height: 34.px,
                                      width: 34.px)
                                ],
                              ),
                            ),
                          ),
                          if (isExpanded)
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              child: Text(
                                'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
                                'Praesent pellentesque congue lorem, vel tincidunt tortor placerat a.',
                                style: TextStyle(color: Color(0xffFFFFFF).withOpacity(0.5)),
                              ),
                            ),
                        ],
                      );
                    }),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tabButton(String title, HelpCenterScreenController controller) {
    bool isSelected = controller.selectedTab.value == title;
    return Expanded(
      child: CommonWidgets.commonElevatedButton(
        height: 60.px,
        borderRadius: 60.px.toDouble(),
        onPressed: () {
          controller.selectedTab.value = title;
        },
        child: Text(title,
            style: MyTextStyle.blackBold16.copyWith(
              fontFamily: 'poppinsBold',
              color: isSelected ? Colors.white : primaryColor,
            )),
        buttonColor: isSelected ? primaryColor : const Color(0xFF002E30),
      ),

      //   GestureDetector(
      //   onTap: () => controller.selectedTab.value = title,
      //   child: Container(
      //     padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
      //     decoration: BoxDecoration(
      //       color: isSelected ? Colors.cyanAccent : const Color(0xFF013237),
      //       borderRadius: BorderRadius.circular(30),
      //     ),
      //     child: Text(
      //       title,
      //       style: TextStyle(
      //         color: isSelected ? Colors.black : Colors.white,
      //         fontWeight: FontWeight.w600,
      //       ),
      //     ),
      //   ),
    );
  }
}
