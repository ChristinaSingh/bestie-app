import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/common/common_widgets.dart';
import 'package:bestie/app/data/constants/icons_constant.dart';
import 'package:bestie/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/app_bar.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/progress_screen_controller.dart';

class ProgressScreenView extends GetView<ProgressScreenController> {
  const ProgressScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: buildAppBar(context),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.px),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40.px),
              Text(
                StringConstants.myProgress,
                style: MyTextStyle.whiteStyle18.copyWith(
                  fontSize: 22.px,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 20.px),
              Row(
                children: [
                  Text(
                    StringConstants.chapter,
                    style: MyTextStyle.whiteStyle18.copyWith(
                      fontSize: 18.px,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Spacer(),
                  Text(
                    "The Magic Tree",
                    style: MyTextStyle.whiteStyle18.copyWith(
                      fontSize: 18.px,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.px),
              Align(
                alignment: Alignment.center,
                child: CircularPercentIndicator(
                  radius: 60.0,
                  lineWidth: 16.0,
                  percent: 0.5,
                  animation: true,
                  circularStrokeCap: CircularStrokeCap.round,
                  center: Text(
                    "50%",
                    style: TextStyle(
                      fontSize: 28.0,
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  progressColor: Color(0xff007AFF),
                  backgroundColor: Color(0xff00254C),
                  footer: Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Text(
                      StringConstants.languageKnowledge,
                      style: MyTextStyle.whiteStyle18.copyWith(
                        fontSize: 18.px,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30.px),

              /// First row of progress
              _buildProgressRow(
                leftTitle: "3 Words learned",
                leftIcon: IconConstants.icProgress,
                rightTitle: "1 Badge",
                rightIcon: IconConstants.icBadge,
              ),

              SizedBox(height: 18.px),
              Text(
                StringConstants.rating,
                style: MyTextStyle.whiteStyle18.copyWith(
                  fontSize: 18.px,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 18.px),

              /// Second row of progress (can be modified)
              _buildProgressRow(
                leftTitle: "3 Words learned",
                leftIcon: IconConstants.icProgress,
                rightTitle: "1 Badge",
                rightIcon: IconConstants.icBadge,
              ),

              SizedBox(height: 24.px),
              CommonWidgets.commonElevatedButton(
                onPressed: () {
             Get.toNamed(Routes.LESSONS_SCREEN) ;
                },
                borderRadius: 20.px,
                child: Text(
                  StringConstants.goToLesson,
                  style: MyTextStyle.blackBold16.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(height: 20.px),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressRow({
    required String leftTitle,
    required String leftIcon,
    required String rightTitle,
    required String rightIcon,
  }) {
    return Row(
      children: [
        Expanded(
          child: ProgressItemCard(
            title: leftTitle,
            imagePath: leftIcon,
          ),
        ),
        Container(
          height: 118,
          width: 1,
          color: Color(0xff262626),
          margin: EdgeInsets.symmetric(horizontal: 10),
        ),
        Expanded(
          child: ProgressItemCard(
            title: rightTitle,
            imagePath: rightIcon,
          ),
        ),
      ],
    );
  }
}

class ProgressItemCard extends StatelessWidget {
  final String title;
  final String imagePath;

  const ProgressItemCard({
    super.key,
    required this.title,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 118,
      padding: EdgeInsets.all(12.px),
      decoration: BoxDecoration(
        color: Color(0xff262626),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CommonWidgets.appIconsSvg(assetName: imagePath),
          SizedBox(height: 10.px),
          Text(
            title,
            style: MyTextStyle.whiteStyle12.copyWith(
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
