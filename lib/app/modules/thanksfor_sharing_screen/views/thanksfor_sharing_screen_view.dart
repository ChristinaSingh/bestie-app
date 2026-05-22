import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/apis/api_models/registration_quiz_result_model.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/thanksfor_sharing_screen_controller.dart';

class ThanksForSharingScreenView
    extends GetView<ThanksforSharingScreenController> {
  const ThanksForSharingScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              ImageConstants.imgBoy,
              fit: BoxFit.cover,
            ),
          ),

          // Blur
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 2.5, sigmaY: 2.5),
              child: const SizedBox(),
            ),
          ),

          // Strong readable scrim (THIS is the main fix)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.22),
                    Colors.black.withOpacity(0.50),
                    Colors.black.withOpacity(0.22),
                  ],
                  stops: const [0.0, 0.55, 1.0],
                ),
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.px),
              child: Column(
                children: [
                  _header(context),
                  SizedBox(height: 14.px),

                  // Only body is reactive
                  Expanded(
                    child: Obx(() => _bodyContent()),
                  ),

                  SizedBox(height: 12.px),
                  _bottomButton(),
                  SizedBox(height: 18.px),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomButton() {
    return CommonWidgets.commonElevatedButton(
      onPressed: controller.completeFlowAndGoToLogin,
      borderRadius: 30.px,
      buttonColor: secondaryColorOld,
      child: Text(
        "Explore Bestie",
        style: _headingTextStyle(
            size: 18, weight: FontWeight.w800, color: Colors.white),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: Get.back,
          borderRadius: BorderRadius.circular(40),
          child: Padding(
            padding: EdgeInsets.all(6.px),
            child: Icon(
              Icons.arrow_back_ios_new,
              color: Colors.white.withOpacity(0.95),
              size: 18.px,
            ),
          ),
        ),
        const Spacer(),
        CommonWidgets.appIcons(
          assetName: ImageConstants.imgNewSplash,
          width: ResponsiveSize.widthPercentage(context, 36),
          height: ResponsiveSize.heightPercentage(context, 6.5),
        ),
        const Spacer(),
        SizedBox(width: 26.px), // keeps logo centered
      ],
    );
  }

  Widget _bodyContent() {
    if (controller.inAsyncCall.value) {
      return const Center(
        child: CircularProgressIndicator(color: primaryColor),
      );
    }

    if (controller.errorMessage.value.isNotEmpty) {
      return Center(
        child: _glassCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                controller.errorMessage.value,
                style: _bodyTextStyle(size: 16, weight: FontWeight.w400),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12.px),
              CommonWidgets.commonElevatedButton(
                height: 44.px,
                borderRadius: 14.px,
                onPressed: controller.loadRegistrationResults,
                buttonColor: const Color(0xFF1E5A66),
                child: Text(
                  'Retry',
                  style: _bodyTextStyle(size: 15, weight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final analysis = controller.analysis;
    final learningProfile = controller.learningProfile;
    final responses = controller.responseEntries;
    final strengths = controller.strengths;
    final areas = controller.areasToImprove;
    final registrationData = controller.registrationData.value;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title inside glass card to always be readable
          _glassCard(
            padding: EdgeInsets.all(16.px),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  StringConstants.thanksForSharing,
                  style: _headingTextStyle(size: 26, weight: FontWeight.w600),
                ),
                SizedBox(height: 8.px),
                Text(
                  (analysis?.summary.trim().isNotEmpty ?? false)
                      ? analysis!.summary
                      : StringConstants.basedOnYourGoal,
                  style: _bodyTextStyle(size: 16, weight: FontWeight.w400),
                ),
              ],
            ),
          ),

          SizedBox(height: 12.px),

          _glassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your current level: ${analysis?.level ?? 'Beginner'}',
                  style: _headingTextStyle(size: 18, weight: FontWeight.w700),
                ),
                SizedBox(height: 10.px),
                Wrap(
                  spacing: 8.px,
                  runSpacing: 8.px,
                  children: [
                    _metricChip(
                        title: 'Overall',
                        value: '${analysis?.overallScore ?? 0}'),
                    _metricChip(
                        title: 'Vocabulary',
                        value: '${analysis?.vocabularyScore ?? 0}'),
                    _metricChip(
                        title: 'Motivation',
                        value: '${analysis?.motivationScore ?? 0}'),
                    _metricChip(
                        title: 'Daily Min',
                        value: '${learningProfile?.dailyPracticeGoal ?? 0}'),
                  ],
                ),
                SizedBox(height: 12.px),
                Text(
                  'Quiz date: ${registrationData?.quizCompletionDate ?? 'Not recorded'}',
                  style: _bodyTextStyle(
                      size: 14, weight: FontWeight.w400, color: Colors.white70),
                ),
              ],
            ),
          ),

          SizedBox(height: 12.px),

          _tagSection(
            title: 'Your strengths',
            values: strengths,
            emptyText: 'We are still collecting your strengths.',
          ),

          SizedBox(height: 12.px),

          _tagSection(
            title: 'Focus next',
            values: areas,
            emptyText: 'No major weak area found yet.',
          ),

          SizedBox(height: 12.px),

          Text(
            'Your shared answers',
            style: _headingTextStyle(size: 18, weight: FontWeight.w700),
          ),
          SizedBox(height: 8.px),

          ...responses.take(5).map((entry) => _responseTile(entry.value)),

          SizedBox(height: 10.px),
        ],
      ),
    );
  }

  Widget _glassCard({
    required Widget child,
    EdgeInsets? padding,
  }) {
    return Container(
      width: double.infinity,
      padding: padding ?? EdgeInsets.all(16.px),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1418).withOpacity(0.72),
        borderRadius: BorderRadius.circular(18.px),
        border: Border.all(color: Colors.white.withOpacity(0.10), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _metricChip({required String title, required String value}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.px, vertical: 7.px),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(30.px),
        border: Border.all(color: Colors.white.withOpacity(0.12)),
      ),
      child: Text(
        '$title: $value',
        style: _bodyTextStyle(size: 14.5, weight: FontWeight.w600),
      ),
    );
  }

  Widget _tagSection({
    required String title,
    required List<String> values,
    required String emptyText,
  }) {
    return _glassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: _headingTextStyle(size: 17, weight: FontWeight.w700)),
          SizedBox(height: 10.px),
          if (values.isEmpty)
            Text(
              emptyText,
              style: _bodyTextStyle(
                  size: 14.5, weight: FontWeight.w400, color: Colors.white70),
            )
          else
            Wrap(
              spacing: 8.px,
              runSpacing: 8.px,
              children: values.map((value) {
                return Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.px, vertical: 8.px),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.09),
                    borderRadius: BorderRadius.circular(14.px),
                    border: Border.all(color: Colors.white.withOpacity(0.12)),
                  ),
                  child: Text(
                    value,
                    style: _bodyTextStyle(size: 14.5, weight: FontWeight.w600),
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }

  Widget _responseTile(RegistrationResponseItem responseItem) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 8.px),
      padding: EdgeInsets.all(14.px),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1418).withOpacity(0.72),
        borderRadius: BorderRadius.circular(16.px),
        border: Border.all(color: Colors.white.withOpacity(0.10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            responseItem.question,
            style: _headingTextStyle(size: 15.5, weight: FontWeight.w700),
          ),
          SizedBox(height: 6.px),
          Text(
            responseItem.answerDisplay,
            style: _bodyTextStyle(
                size: 14.5, weight: FontWeight.w400, color: Colors.white70),
          ),
        ],
      ),
    );
  }

  TextStyle _headingTextStyle({
    double size = 22,
    FontWeight weight = FontWeight.w700,
    Color color = Colors.white,
  }) {
    return MyTextStyle.whiteStyle20.copyWith(
      fontSize: size.px,
      fontWeight: weight,
      color: color,
      height: 1.2,
    );
  }

  TextStyle _bodyTextStyle({
    double size = 16,
    FontWeight weight = FontWeight.w700,
    Color color = Colors.white,
  }) {
    return MyTextStyle.whiteStyle14.copyWith(
      fontSize: size.px,
      fontWeight: FontWeight.w700,
      color: Colors.white,
      height: 1.25,
    );
  }
}
