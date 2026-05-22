import 'package:bestie/app/common/progress_bar.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/app_bar.dart';
import '../../../common/common_widgets.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/string_constants.dart';
import '../../../routes/app_pages.dart';
import '../controllers/chapters_screen_controller.dart';

class ChaptersScreenView extends GetView<ChaptersScreenController> {
  const ChaptersScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    final List<String> popularLessons = [
      "Master Your Daily Routine in 7 Days",
      "Boost Focus with Mindful Exercises",
      "Healthy Eating Habits That Stick",
      "Stress Management for Busy Minds",
      "The Ultimate Guide to Personal Growth"
    ];

    final List<String> trendingLessons = [
      "How to Build Better Habits in 30 Days",
      "Sleep Science: Unlock Your Full Energy",
      "Quick Meditations for Inner Peace",
      "Declutter Your Mind & Environment",
      "Motivation Hacks to Stay Productive"
    ];

    return Scaffold(
        backgroundColor: Colors.black,
        appBar: buildAppBar(context),
        body: Obx(
          () {
            controller.count.value;
            return ProgressBar(
              inAsyncCall: controller.inAsyncCall.value,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 25.px),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 40.px),
                    Text(
                      StringConstants.popularLessons,
                      style: MyTextStyle.whiteStyle18.copyWith(
                        fontSize: 18.px,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 14.px),
                    Expanded(
                      child: ListView.builder(
                        itemCount: controller.userChapters.length,
                        itemBuilder: (context, index) => GestureDetector(
                          onTap: () {
                            Get.toNamed(
                              Routes.LESSONS_DETAILS_SCREEN,
                              arguments: {
                                "lessonId": controller.lessonId,
                                "chapterTitle": controller.userChapters[index].title,
                              },
                            );
                          },

                          child: Container(
                            margin: EdgeInsets.only(bottom: 12.px),
                            width: double.maxFinite,
                            padding: EdgeInsets.all(14.px),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.px),
                              color: const Color(0xff262626),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                CommonWidgets.appIconsSvg(
                                  assetName: IconConstants.icLessonCard,
                                  height: 56.px,
                                  width: 56.px,
                                ),
                                SizedBox(width: 12.px),
                                Expanded(
                                  child: Text(
                                    controller.userChapters[index].title ?? "",
                                    style: MyTextStyle.whiteStyle16.copyWith(
                                      fontSize: 14.px,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 12.px),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.white,
                                  size: 18.px,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    // SizedBox(height: 30.px),
                    // Text(
                    //   StringConstants.trendingLessons,
                    //   style: MyTextStyle.whiteStyle18.copyWith(
                    //     fontSize: 18.px,
                    //     fontWeight: FontWeight.w500,
                    //   ),
                    // ),
                    // SizedBox(height: 14.px),
                    // Expanded(
                    //   child: ListView.builder(
                    //     itemCount: trendingLessons.length,
                    //     itemBuilder: (context, index) => GestureDetector(
                    //       onTap: () {
                    //         Get.toNamed(Routes.LESSONS_DETAILS_SCREEN) ;
                    //         Get.toNamed(Routes.LESSONS_DETAILS_SCREEN) ;
                    //       },
                    //       child: Container(
                    //         margin: EdgeInsets.only(bottom: 12.px),
                    //         width: double.maxFinite,
                    //         padding: EdgeInsets.all(14.px),
                    //         decoration: BoxDecoration(
                    //           borderRadius: BorderRadius.circular(12.px),
                    //           color: const Color(0xff262626),
                    //         ),
                    //         child: Row(
                    //           crossAxisAlignment: CrossAxisAlignment.center,
                    //           children: [
                    //             CommonWidgets.appIconsSvg(
                    //               assetName: IconConstants.icLessonCard,
                    //               height: 56.px,
                    //               width: 56.px,
                    //             ),
                    //             SizedBox(width: 12.px),
                    //             Expanded(
                    //               child: Text(
                    //                 trendingLessons[index],
                    //                 style: MyTextStyle.whiteStyle16.copyWith(
                    //                   fontSize: 14.px,
                    //                   fontWeight: FontWeight.w400,
                    //                 ),
                    //               ),
                    //             ),
                    //             SizedBox(width: 12.px),
                    //             Icon(
                    //               Icons.arrow_forward_ios,
                    //               color: Colors.white,
                    //               size: 18.px,
                    //             ),
                    //           ],
                    //         ),
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
            );
          },
        ));
  }
}
