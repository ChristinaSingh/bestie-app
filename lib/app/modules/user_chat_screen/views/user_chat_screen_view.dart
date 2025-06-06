import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/common/common_widgets.dart';
import 'package:bestie/app/data/constants/icons_constant.dart';
import 'package:bestie/app/data/constants/image_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../common/responsive_size.dart';
import '../controllers/user_chat_screen_controller.dart';

class UserChatScreenView extends GetView<UserChatScreenController> {
  const UserChatScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: blackColor,
      appBar: _buildAppBar(context),
      body: Padding(
        padding: EdgeInsets.only(
            bottom: 0.px, left: 24.px, right: 24.px, top: 10.px),
        child: Column(
          children: [
            _buildReceiverMessage(
                message:
                    "Lorem ipsum dolor sit amet consectetur. Nibh id nunc vitae mauris sem odio. Urna varius ut.",
                time: "08:21",
                context: context),
            SizedBox(height: 30.px),
            _buildSenderMessage(
                message: "Lorem ipsum dolor sit amet", context: context),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: _buildMessageInput(),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: blackColor,
      elevation: 0,
      leading: Padding(
        padding: EdgeInsets.symmetric(vertical: 14.px),
        child: GestureDetector(
          onTap: (){
            Get.back();
          },
          child: CommonWidgets.appIconsSvg(
            assetName: IconConstants.icArrowBack,
            width: 30,
            height: 30,
          ),
        ),
      ),
      title: Row(
        children: [
          CircleAvatar(
            radius: 22.px,
            backgroundColor: Colors.white,
            backgroundImage:
                AssetImage(ImageConstants.imgBoy), // Replace with actual path
          ),
          SizedBox(width: 10.px),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Marvin McKinney",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.px,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "Online",
                style: TextStyle(
                  color: Color(0xff00FF47),
                  fontSize: 13.px,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReceiverMessage(
      {required String message,
      required String time,
      required BuildContext context}) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(14.px),
            decoration: BoxDecoration(
              color: const Color(0xff4d4d4d),
              borderRadius: BorderRadius.circular(16.px),
            ),
            constraints: BoxConstraints(
              maxWidth: ResponsiveSize.widthPercentage(context, 75),
            ),
            child: Text(
              message,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.px,
              ),
            ),
          ),
          SizedBox(height: 6.px),
          Text(
            time,
            style: TextStyle(
              color: Colors.white54,
              fontSize: 12.px,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSenderMessage(
      {required String message, required BuildContext context}) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: EdgeInsets.all(14.px),
        decoration: BoxDecoration(
          color: const Color(0xff00e1ff),
          borderRadius: BorderRadius.circular(30.px),
        ),
        constraints: BoxConstraints(
          maxWidth: ResponsiveSize.widthPercentage(context, 75),
        ),
        child: Text(
          message,
          style: TextStyle(
            color: Colors.black,
            fontSize: 14.px,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24.px),
      padding: EdgeInsets.symmetric(horizontal: 16.px),
      height: 60.px,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(80.px),
        color: const Color(0xff332e2e),
      ),
      child: Row(
        children: [
          CommonWidgets.appIconsSvg(
            assetName: IconConstants.icUpload,
            color: const Color(0xff00e1ff),
            width: 20.px,
            height: 20.px,
          ),
          SizedBox(width: 12.px),
          Expanded(
            child: TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Type Message...",
                hintStyle: TextStyle(color: Colors.white54),
                border: InputBorder.none,
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.all(10.px),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xff00e1ff),
            ),
            child: Icon(Icons.send, color: Colors.white, size: 20.px),
          ),
        ],
      ),
    );
  }
}
