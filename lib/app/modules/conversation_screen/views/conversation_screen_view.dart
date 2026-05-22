import 'package:bestie/app/common/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/app_bar.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../../chat_screen/controllers/chat_screen_controller.dart';
import '../controllers/conversation_screen_controller.dart';

class ConversationScreenView extends GetView<ConversationScreenController> {
//  const ConversationScreenView({super.key});

  final String from;

  ConversationScreenView({super.key, required this.from});

  @override
  Widget build(BuildContext context) {
    Get.lazyPut<ChatScreenController>(
      () => ChatScreenController(),
    );

    PopupMenuItem<int> _buildPopupSvgItem(int value, String title) {
      return PopupMenuItem<int>(
        value: value,
        child: Row(
          children: [
            const Icon(Icons.circle, size: 6, color: Colors.black),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      );
    }

    PopupMenuItem<int> _dividerItem() {
      return PopupMenuItem<int>(
        enabled: false,
        padding: EdgeInsets.zero,
        height: 1,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Divider(
            height: 0.8,
            thickness: 0.8,
            color: Colors.grey.shade300,
          ),
        ),
      );
    }

    void _showClearChatDialog(
        BuildContext context, ConversationScreenController controller) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          backgroundColor: primary3Color,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: const Text(
            "Clear Chat",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
          content: const Text(
            "Are you sure you want to clear all chat messages?",
            style: TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.w400,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  )),
            ),
            TextButton(
              onPressed: () {
                controller.messages.clear();
                Navigator.pop(context);
              },
              child: const Text("Clear",
                  style: TextStyle(color: Colors.redAccent)),
            ),
          ],
        ),
      );
    }

    return Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: _buildMessageInput(controller),
        backgroundColor: softWhiteNEw,
        appBar: AppBar(
          backgroundColor: softWhiteNEw,
          surfaceTintColor: softWhiteNEw,
          elevation: 0,
          automaticallyImplyLeading: false,
          // Disable default back icon
          title: Row(
            children: [
              from == "NAvBar"
                  ? SizedBox(width: 50,)
                  : GestureDetector(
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
              CommonWidgets.appIcons(
                assetName: IconConstants.icLogoBlackHorizontal,
                width: ResponsiveSize.widthPercentage(context, 35),
                height: ResponsiveSize.heightPercentage(context, 6),
              ),
              Spacer(),

              Obx(() {
                controller.count.value; // Keeps Obx reactive
                return PopupMenuButton<int>(
                  icon: Icon(
                    Icons.more_vert_rounded,
                    color: const Color(0xff00e1ff),
                    size: 28,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: primary3Color,
                  onSelected: (value) {
                    switch (value) {
                      case 0:
                        // 🧠 New Word
                        break;
                      case 1:
                        // 🧠 New Sentence
                        break;
                      case 2:
                        // 🧠 Flow
                        break;
                      case 3:
                        // 🧹 Clear Chat
                        _showClearChatDialog(context, controller);
                        break;
                    }
                  },
                  itemBuilder: (context) => [
                    _buildPopupSvgItem(0, "New Word"),
                    _dividerItem(),
                    _buildPopupSvgItem(1, "New Sentence"),
                    _dividerItem(),
                    _buildPopupSvgItem(2, "Flow"),
                    _dividerItem(),
                    _buildPopupSvgItem(3, "Clear Chat"),
                  ],
                );
              })

              // InkWell(
              //   child: Icon(
              //     Icons.more_vert_rounded,
              //     color: const Color(0xff00e1ff),
              //     size: 28,
              //   ),
              // ),
            ],
          ),
          centerTitle: true,
        ),
        body: Obx(() {
          controller.count.value;
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0.px),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 20.px),
                controller.messages.isEmpty
                    ? Center(
                        child: Text(
                          "How Can I help you?",
                          style: MyTextStyle.whiteStyle18.copyWith(
                              fontSize: 20.px,
                              fontWeight: FontWeight.w700,
                              color: Colors.black),
                        ),
                      )
                    : SizedBox(),
                controller.messages.isEmpty
                    ? SizedBox(height: 40.px)
                    : SizedBox(),

                // Show grid if no chat messages yet
                controller.messages.isEmpty
                    ? GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        crossAxisSpacing: 16.px,
                        mainAxisSpacing: 16.px,
                        childAspectRatio: 2.5,
                        physics: NeverScrollableScrollPhysics(),
                        children: [
                          _buildOptionCard("New Word", 0),
                          _buildOptionCard("New Sentence", 1),
                          _buildOptionCard("Flow", 2),
                          _buildOptionCard("New Word", 3),
                        ],
                      )
                    : Expanded(
                        child: Obx(() => ListView.builder(
                              controller: controller.scrollController,
                              padding: EdgeInsets.only(bottom: 10.px),
                              itemCount: controller.messages.length +
                                  (controller.isLoading.value ? 1 : 0),
                              itemBuilder: (context, index) {
                                // ✅ If this is the loading item, show the loading bubble
                                if (controller.isLoading.value &&
                                    index == controller.messages.length) {
                                  return Align(
                                    alignment: Alignment.centerLeft,
                                    child: Container(
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 4, horizontal: 8),
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const SizedBox(
                                        height: 16,
                                        width: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: secondaryColor,
                                        ),
                                      ),
                                    ),
                                  );
                                }

                                // ✅ Otherwise, build normal message
                                final msg = controller.messages[index];
                                final isUser = msg.sender == 'user';
                                const double bubbleRadius = 18.0;
                                final Color userBubbleColor = primaryColor;
                                final Color aiBubbleColor = Colors.white;

                                return Align(
                                  alignment: isUser
                                      ? Alignment.centerRight
                                      : Alignment.centerLeft,
                                  child: Container(
                                    constraints: BoxConstraints(
                                      maxWidth:
                                          MediaQuery.sizeOf(context).width *
                                              0.70,
                                      minWidth: 0,
                                    ),
                                    margin: const EdgeInsets.symmetric(
                                        vertical: 6, horizontal: 12),
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: isUser
                                          ? userBubbleColor
                                          : aiBubbleColor,
                                      borderRadius: BorderRadius.only(
                                        topLeft:
                                            const Radius.circular(bubbleRadius),
                                        topRight:
                                            const Radius.circular(bubbleRadius),
                                        bottomRight: Radius.circular(
                                            isUser ? 0 : bubbleRadius),
                                        bottomLeft: Radius.circular(
                                            isUser ? bubbleRadius : 0),
                                      ),
                                    ),
                                    child: SelectableText(
                                      msg.message,
                                      textAlign: TextAlign.start,
                                      style: TextStyle(
                                        color: isUser
                                            ? Colors.black
                                            : Colors.black,
                                        fontSize: 20.0,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            )),
                      ),

                SizedBox(height: 120.px),
                // Text(
                //   "Select prompt or write your own.",
                //   style: MyTextStyle.whiteStyle12.copyWith(
                //     color: Colors.white60,
                //     fontSize: 14.px,
                //   ),
                // ),
              ],
            ),
          );
        }));
  }

  // Widget _buildOptionCard(String title,int index) {
  //   return GestureDetector(
  //     onTap:(){
  //       controller.changeTab(index);
  //     },
  //     child: Container(
  //       decoration: BoxDecoration(
  //         // color: const Color(0xff2c2c2c),
  //         color:controller.tabIndex.value==index?primaryColor:Color(0xff2c2c2c),
  //         borderRadius: BorderRadius.circular(16.px),
  //       ),
  //       child: Center(
  //         child: Row(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: [
  //             Text(
  //               title,
  //               textAlign: TextAlign.center,
  //               style: MyTextStyle.whiteStyle14.copyWith(
  //                 fontSize: 15.px,
  //                 fontWeight: FontWeight.w500,
  //                 color: controller.tabIndex.value == index ? Colors.black :Colors.white
  //
  //               ),
  //             ),
  //             SizedBox(width: 6.px),
  //             Icon(Icons.arrow_outward, size: 16.px,
  //               color:controller.tabIndex.value==index?Colors.black:Colors.white
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget _buildMessageBubble(ChatMessage message, BuildContext context) {
    final isUser = message.sender == 'user';
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        width: isUser
            ? MediaQuery.sizeOf(context).width / 2
            : MediaQuery.sizeOf(context).width / 2,
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isUser ? const Color(0xff00e1ff) : Colors.grey.shade800,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          message.message,
          textAlign: TextAlign.end,
          style: TextStyle(color: isUser ? Colors.black : Colors.white),
        ),
      ),
    );
  }

  Widget _buildMessageBubble2(BuildContext context,
      ConversationScreenController controller, int index) {
    final msg = controller.messages[index];
    final isUser = msg.sender == 'user';
    // Define colors based on the image
    final Color userBubbleColor = const Color(0xff00e1ff); // Bright Cyan
    final Color aiBubbleColor = Colors.grey.shade700; // Dark Gray/Slate

    // Define the border radius to create the bubble tail effect
    const double bubbleRadius = 18.0;

    return controller.isLoading.value && index == controller.messages.length
        ? Align(
            alignment: Alignment.centerRight,
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade800,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const SizedBox(
                height: 16,
                width: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              ),
            ),
          )
        : Align(
            alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              // Maintain the width constraints
              constraints: BoxConstraints(
                maxWidth:
                    MediaQuery.sizeOf(context).width * 0.70, // Max 70% width
                minWidth: 0,
              ),
              margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: isUser ? userBubbleColor : aiBubbleColor,
                borderRadius: BorderRadius.only(
                  // All corners are rounded
                  topLeft: const Radius.circular(bubbleRadius),
                  topRight: const Radius.circular(bubbleRadius),
                  // bottomLeft: const Radius.circular(bubbleRadius),
                  // bottomRight: const Radius.circular(bubbleRadius),

                  // The tail: makes the bottom-right corner sharp for user (right-aligned)
                  // or the bottom-left corner sharp for AI (left-aligned)
                  bottomRight: Radius.circular(isUser ? 0 : bubbleRadius),
                  bottomLeft: Radius.circular(isUser ? bubbleRadius : 0),
                ),
              ),
              child: Text(
                msg.message,
                // Text alignment should be 'start' regardless of the sender
                // to look natural inside the bubble.
                textAlign: TextAlign.start,
                style: TextStyle(
                  color: isUser ? Colors.black : Colors.white,
                  // Match the font style from your existing code if possible
                  fontSize: 14.0,
                ),
              ),
            ),
          );
  }

  Widget _buildOptionCard(String title, int index) {
    return Obx(() => GestureDetector(
          onTap: () {
            controller.changeTab(index);
          },
          child: Container(
            decoration: BoxDecoration(
                color: controller.tabIndex.value == index
                    ? primaryColor
                    : primary3Color,
                borderRadius: BorderRadius.circular(16.px),
                border: Border.all(
                    color: primaryColor,
                    width: controller.tabIndex.value == index ? 3 : 0)),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: MyTextStyle.whiteStyle14.copyWith(
                      fontSize: 15.px,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 6.px),
                  Icon(Icons.arrow_outward, size: 16.px, color: Colors.black),
                ],
              ),
            ),
          ),
        ));
  }

  Widget _buildMessageInput(ConversationScreenController controller) {
    return Obx(() {
      controller.count.value;
      return Container(
        margin: EdgeInsets.symmetric(horizontal: 24.px),
        padding: EdgeInsets.symmetric(horizontal: 16.px),
        height: 60.px,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(80.px),
          color: primary3Color,
        ),
        child: Row(
          children: [
            // CommonWidgets.appIconsSvg(
            //   assetName: IconConstants.icSpeaker,
            //   color: const Color(0xff00e1ff),
            //   width: 20.px,
            //   height: 20.px,
            // ),

            SizedBox(width: 12.px),
            Expanded(
              child: TextField(
                controller: controller.messageController,
                style: MyTextStyle.whiteStyle14.copyWith(
                  fontSize: 18.px,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
                onChanged: (value) {
                  controller.messageController.text = value;
                  controller.increment();
                },
                decoration: InputDecoration(
                  hintText: "Type Message...",
                  hintStyle: MyTextStyle.whiteStyle14.copyWith(
                    fontSize: 15.px,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
            GestureDetector(
              onTap: () => controller.sendMessage(4),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: primaryColor,
                ),
                child: const Icon(Icons.send, color: Colors.black87, size: 20),
              ),
            ),
          ],
        ),
      );
    });
  }
}
