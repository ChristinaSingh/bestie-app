import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/common/common_widgets.dart';
import 'package:bestie/app/data/constants/icons_constant.dart';
import 'package:bestie/app/modules/book_screen/views/book_screen_view.dart';
import 'package:bestie/app/modules/chat_screen/controllers/chat_screen_controller.dart';
import 'package:bestie/app/modules/chat_screen/views/chat_screen_view.dart';
import 'package:bestie/app/modules/home_screen/views/home_screen_view.dart';
import 'package:bestie/app/modules/profile_screen/views/profile_screen_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../conversation_screen/views/conversation_screen_view.dart';
import '../controllers/botton_nav_bar_controller.dart';

class BottonNavBarView extends StatelessWidget {
  const BottonNavBarView({super.key});

  @override
  Widget build(BuildContext context) {
    final BottonNavBarController controller = Get.put(BottonNavBarController());

    final List<Map<String, dynamic>> navItems = [
      {'iconPath': IconConstants.icHome, 'label': 'Home'},
      // {'iconPath': IconConstants.icBook, 'label': 'Book'},
      {'iconPath': IconConstants.icMessage, 'label': 'Chat AI'},
      {'iconPath': IconConstants.icProfile, 'label': 'Profile'},
    ];

    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    print("Width::::: $width, Height: $height");

    return Obx(() => WillPopScope(
          onWillPop: () async {
            return await controller.onClickBack();
          },
          child: Scaffold(
            backgroundColor: softWhiteNEw,
            body: SafeArea(
                bottom: true,
                top: false,
                child: controller.pages[selectedIndex.value]),
            bottomNavigationBar: SafeArea(
              bottom: true,
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Grey divider line

                  // Bottom navigation bar
                  Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                    ),
                    padding: EdgeInsetsGeometry.only(top: 10, bottom: 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: List.generate(navItems.length, (index) {
                        bool isSelected = selectedIndex.value == index;
                        return GestureDetector(
                          onTap: () => controller.onItemTapped(index),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: EdgeInsets.symmetric(
                                horizontal: width > 450 ? 15 : 8,
                                vertical: width > 450 ? 8 : 6),
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(width > 450 ? 15 : 12),
                              color: isSelected
                                  ? Colors.white.withOpacity(0.05)
                                  : Colors.transparent,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CommonWidgets.appIconsSvg(
                                  assetName: navItems[index]['iconPath'],
                                  color: isSelected
                                      ? secondaryColor
                                      : Color(0xff7B6F72),
                                  height: width > 450 ? 30 : 24,
                                  width: width > 450 ? 30 : 24,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  navItems[index]['label'],
                                  style: TextStyle(
                                    color: isSelected
                                        ? secondaryColor
                                        : Color(0xff7B6F72),
                                    fontSize: width > 450 ? 25 : 14,
                                    fontWeight: isSelected
                                        ? FontWeight.w400
                                        : FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
