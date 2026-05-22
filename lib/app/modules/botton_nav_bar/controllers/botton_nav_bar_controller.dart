import 'dart:io';
import 'package:bestie/app/common/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../common/common_widgets.dart';
import '../../conversation_screen/controllers/conversation_screen_controller.dart';
import '../../conversation_screen/views/conversation_screen_view.dart';
import '../../home_screen/views/home_screen_view.dart';
import '../../profile_screen/views/profile_screen_view.dart';
import '../../theme_wise_chat/views/theme_wise_chat_view.dart';

var selectedIndex = 0.obs;

class BottonNavBarController extends GetxController {
  void onItemTapped(int index) {
    selectedIndex.value = index;
  }

  final count = 0.obs;

  @override
  void onInit() {
    super.onInit();
    Get.put(ConversationScreenController());
    Future.delayed(Duration(milliseconds: 100), () {
      SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, // Change color
        statusBarIconBrightness: Brightness.dark, // Light or Dark icons
        systemNavigationBarColor: Colors.black, // Navigation bar color
        systemNavigationBarIconBrightness: Brightness.light,
      ));
    });
  }

  List pages = [
    HomeScreenView(),
    ThemeWiseChatView(
      from: 'NAvBar',
    ),
    ProfileScreenView()
  ];

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;

  onClickBack() {
    showExitAppDialog(Get.context!);
  }

  void showExitAppDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: const Color(0xff2c2c2c),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Stack(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 20),
                    Text(
                      'Exit App?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Are you sure you want to close the app?',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white70),
                    ),
                    SizedBox(height: 20),
                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(40),
                          ),
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                          Future.delayed(const Duration(milliseconds: 300), () {
                            exit(0); // Exit the app
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 10),
                          child: Text(
                            'Exit',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: CircleAvatar(
                      radius: 15,
                      backgroundColor: Colors.red,
                      child: Icon(Icons.close, size: 15, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
