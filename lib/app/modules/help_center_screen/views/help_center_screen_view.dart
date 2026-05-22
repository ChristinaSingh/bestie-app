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
      backgroundColor: primaryColor,
      body: SafeArea(
        top: true,
        bottom: false,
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
                                color: secondaryColorOld,
                                onPressed: () {
                                  Get.back();
                                },
                                icon: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: secondaryColorOld,
                                ),
                              ),
                            ),
                            Center(
                              child: Text(
                                StringConstants.helpCenter,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Text(
                          StringConstants.howMayIHelpYou,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.w300,
                          ),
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
                            style: TextStyle(
                                color: Color(0xff302D2D),
                                fontSize: 18,
                                fontWeight: FontWeight.w300),
                            decoration: InputDecoration(
                                icon: Icon(Icons.search),
                                border: InputBorder.none,
                                hintText: 'Search...',
                                hintStyle: TextStyle(
                                    color: Color(0xff302D2D),
                                    fontSize: 18,
                                    fontWeight: FontWeight.w300)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              Container(
                color: softWhiteNEw,
                child: Column(
                  children: [
                    SizedBox(height: 30.px),
                    Obx(() {
                      controller.count.value;
                      return Container(
                        color: softWhiteNEw,
                        padding: EdgeInsets.symmetric(horizontal: 24.px),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _tabButton('FAQ', controller, 0),
                                SizedBox(
                                  width: 20.px,
                                ),
                                _tabButton('Contact us', controller, 1),
                              ],
                            ),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 30),
                    // FAQ List
                    Obx(() {
                      if (controller.tabIndex.value == 0) {
                        // ============= FAQ TAB ==============
                        if (controller.isLoading.value) {
                          return const Center(
                            child:
                                CircularProgressIndicator(color: Colors.black),
                          );
                        }

                        return Container(
                          color: softWhiteNEw,
                          padding: EdgeInsets.symmetric(horizontal: 24.px),
                          child: Column(
                            children: List.generate(controller.faqList.length,
                                (index) {
                              final faq = controller.faqList[index];
                              bool isExpanded =
                                  controller.expandedIndex.value == index;

                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      controller.expandedIndex.value =
                                          isExpanded ? -1 : index;
                                    },
                                    child: Container(
                                      margin:
                                          EdgeInsets.symmetric(vertical: 8.px),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 16),
                                      decoration: BoxDecoration(
                                        color: primaryColor.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              faq.question,
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w300,
                                              ),
                                            ),
                                          ),
                                          CommonWidgets.appIconsSvg(
                                            assetName: isExpanded
                                                ? IconConstants.icExpanded
                                                : IconConstants.icNormal,
                                            height: 34.px,
                                            width: 34.px,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  if (isExpanded)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 8),
                                      child: Text(
                                        faq.answer,
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w300,
                                        ),
                                      ),
                                    ),
                                ],
                              );
                            }),
                          ),
                        );
                      } else {
                        // ============= CONTACT US TAB ==============
                        return contactUsWidget(controller);
                      }
                    }),

                    SizedBox(height: 80.px),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _tabButton(
      String title, HelpCenterScreenController controller, int index) {
    bool isActive = controller.tabIndex.value == index;

    return GestureDetector(
      onTap: () => controller.changeTab(index),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 22, vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? primaryColor : const Color(0xFF013237),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(title,
            style: TextStyle(
              color: isActive ? Colors.black : primaryColor,
              fontSize: 15,
              fontWeight: FontWeight.w400,
            )

            // MyTextStyle.blackStyle16.copyWith(
            //   color: isActive ? Colors.black : primaryColor,
            //     fontSize: 15, fontWeight: FontWeight.bold),

            // TextStyle(
            //   color: isActive ? Colors.black : primaryColor,
            //   fontWeight: FontWeight.bold,
            // ),
            ),
      ),
    );
  }

  Widget contactUsWidget(HelpCenterScreenController controller) {
    return Obx(() {
      return Stack(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 24.px),
            height: MediaQuery.of(Get.context!).size.height * 0.6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Contact Us",
                  style: const TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w300),
                ),
                SizedBox(height: 20.px),
                _inputField("subject",
                    controller: controller.fullNameController),
                SizedBox(height: 15),
                _inputField(
                  "Message",
                  controller: controller.messageController,
                  maxLines: 5,
                ),
                SizedBox(height: 20),
                GestureDetector(
                  onTap: () {
                    controller.sendMessage();
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        "Submit",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w300,
                          fontSize: 20
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 50),
              ],
            ),
          ),

          // ---------------- LOADING OVERLAY ----------------
          if (controller.showLoading.value)
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.5),
                child: const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              ),
            ),
        ],
      );
    });
  }

  Widget _inputField(String hint,
      {int maxLines = 1, required TextEditingController controller}) {
    return TextField(
      maxLines: maxLines,
      controller: controller,
      style: const TextStyle(color: Colors.black),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.black.withOpacity(0.5),
        fontSize: 18,
        fontWeight: FontWeight.w300),
        filled: true,
        fillColor: primary4Color,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class FaqModel {
  final int id;
  final String question;
  final String answer;

  FaqModel({
    required this.id,
    required this.question,
    required this.answer,
  });

  factory FaqModel.fromJson(Map<String, dynamic> json) {
    return FaqModel(
      id: json["id"],
      question: json["question"],
      answer: json["answer"],
    );
  }
}
