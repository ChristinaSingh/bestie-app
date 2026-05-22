import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/common/progress_bar.dart';
import 'package:bestie/app/data/constants/icons_constant.dart';
import 'package:bestie/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/book_screen_controller.dart';

class BookScreenView extends GetView<BookScreenController> {
  const BookScreenView({super.key});

  // Sample data list
  final List<Map<String, dynamic>> books = const [
    {
      'title': 'Winter Fairy',
      'author': 'Martin Franci',
      'progress': 0.71,
    },
    {
      'title': 'Spring Blossom',
      'author': 'Emily Clark',
      'progress': null,
    },
    {
      'title': 'Summer Dreams',
      'author': 'James Turner',
      'progress': null,
    },
    {
      'title': 'Autumn Whisper',
      'author': 'Sophia Reed',
      'progress': null,
    },
    {
      'title': 'Midnight Tales',
      'author': 'Liam Scott',
      'progress': null,
    },
    {
      'title': 'Ocean Secrets',
      'author': 'Olivia Morgan',
      'progress': null,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Padding(
        padding: EdgeInsets.only(top: 24.px, left: 24.px, right: 24.px),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30.px),
            Align(
              alignment: Alignment.topCenter,
              child: CommonWidgets.appIcons(
                assetName: ImageConstants.imgSplash,
                width: ResponsiveSize.widthPercentage(context, 35),
                height: ResponsiveSize.heightPercentage(context, 6),
              ),
            ),
            SizedBox(height: 35.px),
            Text(StringConstants.book,
                style: MyTextStyle.whiteStyle18
                    .copyWith(fontSize: 22.px, fontWeight: FontWeight.w500)),
            SizedBox(height: 20.px),
            Expanded(
              child: ListView.builder(
                itemCount: books.length,
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  final book = books[index];
                  final progress = book['progress'] as double?;

                  return Padding(
                    padding: EdgeInsets.only(bottom: 20.px),
                    child: Container(
                      padding: EdgeInsets.all(12.px),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25.px),
                        color: Color(0xff333333),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                height: 95,
                                width: 95.px,
                                padding: EdgeInsets.all(20.px),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15.px),
                                  color: Colors.white,
                                ),
                                child: CommonWidgets.appIconsSvg(
                                  assetName: IconConstants.icDoc,
                                ),
                              ),
                              SizedBox(width: 17.px),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(book['title'],
                                      style: MyTextStyle.whiteBold16),
                                  SizedBox(height: 5.px),
                                  Text(book['author'],
                                      style: MyTextStyle.whiteStyle14),
                                ],
                              ),
                              Spacer(),
                              GestureDetector(
                                onTap: (){
                                  Get.toNamed(Routes.PROGRESS_SCREEN);
                                },
                                child: CommonWidgets.appIconsSvg(
                                  assetName: IconConstants.icArrow,
                                  height: 30.px,
                                  width: 30.px,
                                ),
                              ),
                            ],
                          ),
                          if (progress != null) ...[
                            SizedBox(height: 14.px),
                            CustomProgressBar(value: progress),
                          ],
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

class CustomProgressBar extends StatelessWidget {
  final double value;

  const CustomProgressBar({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 22,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          FractionallySizedBox(
            widthFactor: value,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.cyanAccent,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          Center(
            child: Text(
              '${(value * 100).toInt()}% completed',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: blackColor,
                fontSize: 12.px,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
