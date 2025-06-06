import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/app_bar.dart';
import '../../../common/common_widgets.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/conversation_screen_controller.dart';

class ConversationScreenView extends GetView<ConversationScreenController> {
  const ConversationScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: _buildMessageInput(),
      backgroundColor: Colors.black,
      appBar: buildAppBar(context),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.0.px),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 40.px),
            Center(
              child: Text(
                "How Can I help you?",
                style: MyTextStyle.whiteStyle18.copyWith(
                  fontSize: 20.px,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: 40.px),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              crossAxisSpacing: 16.px,
              mainAxisSpacing: 16.px,
              childAspectRatio: 2.5,
              physics: NeverScrollableScrollPhysics(),
              children: [
                _buildOptionCard("New Word"),
                _buildOptionCard("New Sentence"),
                _buildOptionCard("Flow"),
                _buildOptionCard("New Word"),
              ],
            ),
            SizedBox(height: 20.px),
            Text(
              "Select prompt or write you own.",
              style: MyTextStyle.whiteStyle12.copyWith(
                color: Colors.white60,
                fontSize: 14.px,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionCard(String title) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xff2c2c2c),
        borderRadius: BorderRadius.circular(16.px),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: MyTextStyle.whiteStyle14.copyWith(
                fontSize: 15.px,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(width: 6.px),
            Icon(Icons.arrow_outward, size: 16.px, color: Colors.white),
          ],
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
