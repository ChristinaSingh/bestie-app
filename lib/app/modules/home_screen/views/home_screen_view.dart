import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/common/common_widgets.dart';
import 'package:bestie/app/common/text_styles.dart';
import 'package:bestie/app/data/constants/icons_constant.dart';
import 'package:bestie/app/data/constants/image_constants.dart';
import 'package:bestie/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../common/responsive_size.dart';
import '../controllers/home_screen_controller.dart';

class HomeScreenView extends GetView<HomeScreenController> {
  const HomeScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    // Define different colors for each container
    final List<Color> gridColors = [
      Color(0xFF00E7F2),
      Color(0xFFF0A64D),
      Color(0xFF20C7FC),
      Color(0xFFA1A000),
    ];

    // Sample grid items (title + icon path)
    final List<Map<String, String>> gridItems = [
      {
        "title": "Continue\nLesson",
        "icon": IconConstants.icContinueLesson,
      },
      {
        "title": "Start a\nConversation",
        "icon": IconConstants.icConversation,
      },
      {
        "title": "Review\nVocabulary",
        "icon": IconConstants.icReview,
      },
      {
        "title": "Track\nProgress",
        "icon": IconConstants.icTrack,
      },
    ];

    return Scaffold(
      extendBody: true,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: CommonWidgets.appIcons(
        assetName: ImageConstants.imgHome,
        width: ResponsiveSize.widthPercentage(context, 100),
        height: ResponsiveSize.heightPercentage(context, 25),
      ),
      body: Padding(
        padding: EdgeInsets.all(24.px),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20.px),
            CommonWidgets.appIcons(
              assetName: ImageConstants.imgSplash,
              width: ResponsiveSize.widthPercentage(context, 35),
              height: ResponsiveSize.heightPercentage(context, 6),
            ),
            SizedBox(height: 20.px),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Hi Sahil",
                      style: MyTextStyle.whiteStyle14.copyWith(
                        color: Color(0xff037EFB),
                        fontSize: 36.px,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 1),
                    Text(
                      "Welcome",
                      style: MyTextStyle.whiteBold14.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  ],
                ),
                Spacer(),
                GestureDetector(
                  onTap: () {
                    Get.toNamed(Routes.SUGGESTIONS_SCREEN);
                  },
                  child: CommonWidgets.appIconsSvg(
                    assetName: IconConstants.icBell,
                    width: 48.px,
                    height: 48.px,
                  ),
                )
              ],
            ),
            Expanded(
              child: GridView.builder(
                itemCount: gridItems.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 1.1,
                ),
                itemBuilder: (context, index) {
                  final item = gridItems[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: gridColors[index % gridColors.length],
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(2, 4),
                        ),
                      ],
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () {
                        switch (index) {
                          case 0:
                            Get.toNamed(Routes.CONTINUE_LESSON_SCREEN);
                            break;
                          case 1:
                            print("Start a Conversation tapped");
                            Get.toNamed(Routes.CONVERSATION_SCREEN);
                            break;
                          case 2:
                            print("Review Vocabulary tapped");
                            Get.toNamed(Routes.VOCABULARY_SCREEN);
                            break;
                          case 3:
                            print("Track Progress tapped");
                            Get.toNamed(Routes.TRACK_PROGRESS_SCREEN);
                            break;
                        }
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CommonWidgets.appIconsSvg(
                            assetName: item["icon"]!,
                            width: 42.px,
                            height: 42.px,
                          ),
                          SizedBox(height: 12.px),
                          Text(
                            item["title"]!,
                            textAlign: TextAlign.center,
                            style: MyTextStyle.whiteStyle14.copyWith(
                              fontSize: 18.px,
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
