import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../../../routes/app_pages.dart';
import '../controllers/intermediate_words_screen_controller.dart';

class IntermediateWordsScreenView
    extends GetView<IntermediateWordsScreenController> {
  const IntermediateWordsScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Obx(() {
        controller.count.value;
        return Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: Image.asset(
                ImageConstants.imgBoy,
                fit: BoxFit.cover,
              ),
            ),
            // Blur effect
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                child: Container(color: Colors.black.withOpacity(0)),
              ),
            ),
            // Dark overlay
            Positioned.fill(
              child: Container(color: const Color(0xff083026).withOpacity(0.7)),
            ),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.px),
                child: Column(
                  children: [
                    // Top Section (Back & Logo)
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: CommonWidgets.appIconsSvg(
                            assetName: IconConstants.icBack,
                            width: 32.px,
                            height: 32.px,
                          ),
                        ),
                        const Spacer(),
                        CommonWidgets.appIcons(
                          assetName: ImageConstants.imgSplash,
                          width: ResponsiveSize.widthPercentage(context, 35),
                          height: ResponsiveSize.heightPercentage(context, 6),
                        ),
                        const Spacer(),
                      ],
                    ),
                    SizedBox(height: 24.px),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          StringConstants.howManyEnglishWordsDoYouKnow,
                          textAlign: TextAlign.center,
                          style: MyTextStyle.whiteStyle20.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: 26.px,
                          ),
                        ),
                        SizedBox(height:10.px),
                        Text(
                          StringConstants.markTheIntermediateWordsYouKnowWell,
                          textAlign: TextAlign.center,
                          style: MyTextStyle.whiteStyle20.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: 16.px,
                          ),
                        ),

                      ],
                    ),
                    SizedBox(height: 30.px),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Obx((){
                          return Wrap(
                              spacing:13,
                              runSpacing:10,
                              children:controller.words.map((word){
                                final isSelected = controller.selectedWords.contains(word);
                                return GestureDetector(
                                  onTap:() {
                                    controller.toggleWord(word);
                                  },
                                  child:Container(
                                    padding:EdgeInsets.symmetric(horizontal:16.px,vertical:10.px),
                                    decoration:BoxDecoration(
                                      color:isSelected ?primaryColor:box1Color,
                                      borderRadius:BorderRadius.circular(10.px),
                                    ),
                                    child:Text(word,
                                        style:MyTextStyle.titleStyle16b.copyWith(
                                          color:isSelected?Colors.black:Colors.white,
                                        )),
                                  ),

                                );
                              }).toList()
                          );
                        }),
                      ),
                    ),
                    SizedBox(height: 30.px),
                    CommonWidgets.commonElevatedButton(
                      onPressed: () {
                        Get.toNamed(Routes.STRUGGLE_LEARNING_SCREEN);
                      },
                      borderRadius: 30.px,
                      child: Text(
                        StringConstants.continueButton,
                        style: MyTextStyle.titleStyleCustom(
                          17,
                          FontWeight.w400,
                          const Color(0xff000000),
                        ),
                      ),
                    ),
                    SizedBox(height: 10.px),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
