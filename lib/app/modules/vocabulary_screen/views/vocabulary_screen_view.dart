import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/app_bar.dart';
import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/vocabulary_screen_controller.dart';

class VocabularyScreenView extends GetView<VocabularyScreenController> {
  const VocabularyScreenView({super.key});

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
      backgroundColor: softWhiteNEw,
      extendBody: true,
      appBar: buildAppBar(context),
      body: Padding(
        padding: EdgeInsets.only(top: 24.px, left: 24.px, right: 24.px),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 35.px),
            Text(StringConstants.reviewVocab,
                style: MyTextStyle.whiteStyle18.copyWith(
                    fontSize: 22.px,
                    fontWeight: FontWeight.w700,
                    color: Colors.black)),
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
                        color: primaryColor.withOpacity(0.7),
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
                                  color: primary3Color,
                                ),
                                child: CommonWidgets.appIconsSvg(
                                    assetName: IconConstants.icDoc,
                                    color: secondaryColor),
                              ),
                              SizedBox(width: 17.px),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(book['title'],
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 20.0,
                                        fontWeight: FontWeight.w400,
                                      )),
                                  SizedBox(height: 5.px),
                                  Text(book['author'],
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 16.0,
                                        fontWeight: FontWeight.w300,
                                      )),
                                ],
                              ),
                              Spacer(),
                              CommonWidgets.appIconsSvg(
                                  assetName: IconConstants.icArrow,
                                  height: 30.px,
                                  width: 30.px,
                                  color: secondaryColor),
                            ],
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
