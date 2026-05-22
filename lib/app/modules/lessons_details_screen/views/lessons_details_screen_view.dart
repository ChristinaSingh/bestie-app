import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/common/progress_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/app_bar.dart';
import '../../../common/text_styles.dart';
import '../controllers/lessons_details_screen_controller.dart';
import '../../../data/apis/api_models/get_chapter_content_model.dart';

class LessonsDetailsScreenView extends GetView<LessonsDetailsScreenController> {
  const LessonsDetailsScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: buildAppBar(context),
      body: Obx(() {
        return ProgressBar(
          inAsyncCall: controller.inAsyncCall.value,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.px),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.px),
                Text(
                  controller.chapterTitle,
                  style: MyTextStyle.whiteStyle18.copyWith(
                    fontSize: 22.px,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 20.px),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _circleButton(icon: Icons.close),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.px),
                        child: LinearProgressIndicator(
                          borderRadius: BorderRadius.circular(20.px),
                          minHeight: 6,
                          value: 0.3,
                          backgroundColor: Colors.white12,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            primaryColor,
                          ),
                        ),
                      ),
                    ),
                    _circleButton(icon: Icons.more_vert),
                  ],
                ),
                SizedBox(height: 20.px),
                Expanded(
                  child: PageView.builder(
                    controller: PageController(viewportFraction: 0.99), // 👈 90% of screen width
                    itemCount: controller.contentItems.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.px), // 👈 small spacing
                        child: _contentCard(controller.contentItems[index]),
                      );
                    },
                  ),
                ),

              ],
            ),
          ),
        );
      }),
    );
  }

  /// Icon Button Container
  Widget _circleButton({required IconData icon}) {
    return Container(
      height: 40.px,
      width: 40.px,
      decoration: BoxDecoration(
        color: const Color(0xff131313),
        borderRadius: BorderRadius.circular(12.px),
      ),
      child: Center(
        child: Icon(icon, color: Colors.white, size: 20.px),
      ),
    );
  }

  /// Content Card using `ContentItem`
  Widget _contentCard(ContentItem item) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20.px),
          child: Image.network(
            'https://i.imgur.com/0y8Ftya.png',
            height: 200.px,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: 20.px),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 20.px, horizontal: 20.px),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(24.px),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24.px, vertical: 6.px),
                decoration: BoxDecoration(
                  color: const Color(0xFF262626),
                  borderRadius: BorderRadius.circular(14.px),
                ),
                child: Text(
                  item.contentTitle ?? "No Title",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.px,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(height: 10.px),
              Text(
                item.contentDescription ?? "No description available.",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14.px,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 20.px),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _iconCircle(icon: Icons.mic),
                  SizedBox(width: 20.px),
                  _iconCircle(icon: Icons.volume_up),
                ],
              ),

              SizedBox(height: 25.px),
              Column(
                children: [
                  OutlinedButton(
                    onPressed: () {
                      debugPrint("I Want To Learn This tapped");
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.cyanAccent),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.px),
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: 10.px,
                        horizontal: 18.px,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "I Want To Learn This",
                        style: TextStyle(
                          color: Colors.cyanAccent,
                          fontSize: 15.px,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10.px),
                  ElevatedButton(
                    onPressed: () {
                      debugPrint("I Know This tapped");
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.cyanAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.px),
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: 10.px,
                        horizontal: 18.px,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "I Know This",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 15.px,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Icon Circle
  Widget _iconCircle({required IconData icon}) {
    return Container(
      height: 50.px,
      width: 50.px,
      decoration: BoxDecoration(
        color: const Color(0xff2c2c2c),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 24.px),
    );
  }
}
