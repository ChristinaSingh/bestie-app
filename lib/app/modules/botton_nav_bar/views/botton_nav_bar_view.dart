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
import '../controllers/botton_nav_bar_controller.dart';

class BottonNavBarView extends StatelessWidget {
  const BottonNavBarView({super.key});

  @override
  Widget build(BuildContext context) {
    final BottonNavBarController controller = Get.put(BottonNavBarController());

    final List<Map<String, dynamic>> navItems = [
      {'iconPath': IconConstants.icHome, 'label': 'Home'},
      {'iconPath': IconConstants.icBook, 'label': 'Book'},
      {'iconPath': IconConstants.icMessage, 'label': 'Chat'},
      {'iconPath': IconConstants.icProfile, 'label': 'Profile'},
    ];
    List pages = [
      HomeScreenView(),
      BookScreenView(),
      ChatScreenView(),
      ProfileScreenView()
    ];

    return Obx(() => WillPopScope(
          onWillPop: () async {
            return await controller.onClickBack();
          },
          child: Scaffold(
            body: pages[controller.selectedIndex.value],
            bottomNavigationBar: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Grey divider line
                Container(
                  height: 1,
                  color: Colors.grey.shade800,
                ),
                // Bottom navigation bar
                Container(
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 12,
                        offset: Offset(0, -2),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: List.generate(navItems.length, (index) {
                      bool isSelected = controller.selectedIndex.value == index;
                      return GestureDetector(
                        onTap: () => controller.onItemTapped(index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 6),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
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
                                    ? primaryColor
                                    : Color(0xff7B6F72),
                                height: 24,
                                width: 24,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                navItems[index]['label'],
                                style: TextStyle(
                                  color: isSelected
                                      ? primaryColor
                                      : Color(0xff7B6F72),
                                  fontSize: 12.5,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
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
        ));
  }
}
