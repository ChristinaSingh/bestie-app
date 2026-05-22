// ──────────────────────────────────────────────────────────────────────────────
//  tarnslation_quision_screen_view.dart
//  lib/app/modules/tarnslation_quision_screen/views/
// ──────────────────────────────────────────────────────────────────────────────

import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/common/progress_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../data/constants/icons_constant.dart';
import '../controllers/tarnslation_quision_screen_controller.dart';

const _positiveColor = Color(0xFF62B46F);
const _negativeColor = Color(0xFF6E90D8);
const _errorRed = Color(0xFFE74C3C);
const _correctGreen = Color(0xFF27AE60);
const _dropZoneDefault = Color(0xFFF0F4F8);

class TarnslationQuisionScreenView
    extends GetView<TarnslationQuisionScreenController> {
  const TarnslationQuisionScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isTablet = width > 450;

    return Scaffold(
      backgroundColor: softWhiteNEw,
      body: Stack(
        children: [
          _BackgroundDecor(),
          SafeArea(
            child: Obx(() {
              controller.count.value;
              return Column(
                children: [
                  _appBar(context, isTablet),
                  Expanded(
                    child: ProgressBar(
                      inAsyncCall: controller.showLoading.value,
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.fromLTRB(
                          isTablet ? 30.px : 20.px,
                          8.px,
                          isTablet ? 30.px : 20.px,
                          130.px,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _lessonHeaderCard(isTablet),
                            SizedBox(height: 16.px),
                            _progressSection(isTablet),
                            SizedBox(height: 16.px),
                            _modeSwitcher(isTablet),
                            SizedBox(height: 16.px),
                            _questionCard(isTablet),
                            SizedBox(height: 20.px),

                            // Mode-specific content
                            Obx(() {
                              controller.count.value;
                              if (controller.currentMode.value ==
                                  QuizMode.dragMatch) {
                                return _dragMatchSection(isTablet);
                              } else {
                                return _speechSection(isTablet);
                              }
                            }),

                            SizedBox(height: 20.px),
                            _lessonStatsRow(isTablet),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _bottomBar(isTablet),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  APP BAR
  // ──────────────────────────────────────────────────────────────────────
  Widget _appBar(BuildContext context, bool isTablet) {
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: isTablet ? 30.px : 20.px, vertical: 10.px),
      child: Row(
        children: [
          GestureDetector(
            onTap: Get.back,
            child: Container(
              width: isTablet ? 48.px : 40.px,
              height: isTablet ? 48.px : 40.px,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Center(
                child: CommonWidgets.appIconsSvg(
                  assetName: IconConstants.icBack,
                  width: isTablet ? 24.px : 20.px,
                  height: isTablet ? 24.px : 20.px,
                ),
              ),
            ),
          ),
          const Spacer(),
          CommonWidgets.appIcons(
            assetName: IconConstants.icLogoBlackHorizontal,
            width: ResponsiveSize.widthPercentage(context, isTablet ? 19 : 35),
            height: ResponsiveSize.heightPercentage(context, isTablet ? 4 : 6),
          ),
          const Spacer(),
          SizedBox(width: isTablet ? 48.px : 40.px),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  LESSON HEADER
  // ──────────────────────────────────────────────────────────────────────
  Widget _lessonHeaderCard(bool isTablet) {
    final name = controller.lessonName;
    final desc = controller.lessonDescription;
    if (name.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: EdgeInsets.all(isTablet ? 20.px : 16.px),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [progressColor, Color(0xff0a5254)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18.px),
        boxShadow: [
          BoxShadow(
            color: progressColor.withOpacity(0.3),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: isTablet ? 52.px : 44.px,
            height: isTablet ? 52.px : 44.px,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.18),
            ),
            child: Center(
                child: Text('📖',
                    style: TextStyle(fontSize: isTablet ? 22.px : 20.px))),
          ),
          SizedBox(width: 12.px),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: isTablet ? 18.px : 16.px,
                        fontWeight: FontWeight.w700)),
                if (desc.isNotEmpty) ...[
                  SizedBox(height: 3.px),
                  Text(desc,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: Colors.white70,
                          fontSize: isTablet ? 13.px : 11.5.px,
                          fontWeight: FontWeight.w300)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  PROGRESS
  // ──────────────────────────────────────────────────────────────────────
  Widget _progressSection(bool isTablet) {
    return Obx(() {
      controller.count.value;
      final current = controller.currentQNum;
      final total = controller.totalQuestions;
      final percent = controller.progressPercent;

      return Container(
        padding: EdgeInsets.all(isTablet ? 18.px : 14.px),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.px),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 12,
                offset: const Offset(0, 3)),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.px, vertical: 4.px),
                  decoration: BoxDecoration(
                    color: progressColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10.px),
                  ),
                  child: Text('Q $current / $total',
                      style: TextStyle(
                          color: progressColor,
                          fontSize: isTablet ? 14.px : 12.px,
                          fontWeight: FontWeight.w700)),
                ),
                const Spacer(),
                Text('Progress: ${percent.toStringAsFixed(0)}%',
                    style: const TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w300)),
              ],
            ),
            SizedBox(height: 10.px),
            ClipRRect(
              borderRadius: BorderRadius.circular(6.px),
              child: LinearProgressIndicator(
                value: (percent / 100).clamp(0.0, 1.0),
                backgroundColor: Colors.grey.shade200,
                valueColor: const AlwaysStoppedAnimation<Color>(progressColor),
                minHeight: 8,
              ),
            ),
            if (controller.isCompleted) ...[
              SizedBox(height: 10.px),
              Container(
                padding:
                    EdgeInsets.symmetric(horizontal: 14.px, vertical: 6.px),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(12.px),
                  border: Border.all(color: Colors.green.shade300, width: 1),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check_circle_rounded,
                        color: Colors.green, size: 16),
                    SizedBox(width: 6.px),
                    const Text('Lesson Complete! 🎉',
                        style: TextStyle(
                            color: Colors.green,
                            fontSize: 13,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ],
          ],
        ),
      );
    });
  }

  // ──────────────────────────────────────────────────────────────────────
  //  MODE SWITCHER (Speech / Drag)
  // ──────────────────────────────────────────────────────────────────────
  Widget _modeSwitcher(bool isTablet) {
    return Obx(() {
      final mode = controller.currentMode.value;
      return Container(
        padding: EdgeInsets.all(4.px),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(14.px),
        ),
        child: Row(
          children: [
            _modeTab(
              icon: Icons.mic_rounded,
              label: 'Speak',
              isActive: mode == QuizMode.speechRecord,
              onTap: () => controller.switchMode(QuizMode.speechRecord),
              isTablet: isTablet,
            ),
            SizedBox(width: 4.px),
            _modeTab(
              icon: Icons.drag_indicator_rounded,
              label: 'Match',
              isActive: mode == QuizMode.dragMatch,
              onTap: () => controller.switchMode(QuizMode.dragMatch),
              isTablet: isTablet,
            ),
          ],
        ),
      );
    });
  }

  Widget _modeTab({
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
    required bool isTablet,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(vertical: 12.px),
          decoration: BoxDecoration(
            color: isActive ? progressColor : Colors.transparent,
            borderRadius: BorderRadius.circular(12.px),
            boxShadow: isActive
                ? [
                    BoxShadow(
                        color: progressColor.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2))
                  ]
                : [],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon,
                  color: isActive ? Colors.white : Colors.grey.shade600,
                  size: isTablet ? 20.px : 18.px),
              SizedBox(width: 6.px),
              Text(label,
                  style: TextStyle(
                      color: isActive ? Colors.white : Colors.grey.shade600,
                      fontSize: isTablet ? 15.px : 13.px,
                      fontWeight:
                          isActive ? FontWeight.w700 : FontWeight.w500)),
            ],
          ),
        ),
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  QUESTION CARD
  // ──────────────────────────────────────────────────────────────────────
  Widget _questionCard(bool isTablet) {
    final q = controller.currentLesson?.question ?? 'Loading question...';

    return Container(
      padding: EdgeInsets.all(isTablet ? 24.px : 20.px),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.px),
        border: Border.all(color: primaryColor.withOpacity(0.35), width: 1.5),
        boxShadow: [
          BoxShadow(
              color: primaryColor.withOpacity(0.15),
              blurRadius: 14,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 3.px),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8.px),
                ),
                child: Obx(() {
                  final mode = controller.currentMode.value;
                  return Text(
                    mode == QuizMode.speechRecord
                        ? '🎙️ Speak the Answer'
                        : '🔀 Drag to Match',
                    style: TextStyle(
                        color: progressColor,
                        fontSize: 11.px,
                        fontWeight: FontWeight.w700),
                  );
                }),
              ),
            ],
          ),
          SizedBox(height: 8.px),
          Obx(() {
            final mode = controller.currentMode.value;
            return Text(
              mode == QuizMode.speechRecord
                  ? 'Read the sentence below, then record yourself saying the correct translation.'
                  : 'Drag the correct answer into the drop zone below.',
              style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 11.5.px,
                  fontWeight: FontWeight.w400),
            );
          }),
          SizedBox(height: 12.px),
          Text(q,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.w300)),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  DRAG & MATCH SECTION
  // ──────────────────────────────────────────────────────────────────────
  Widget _dragMatchSection(bool isTablet) {
    return Obx(() {
      controller.count.value;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── Drop zones (question slots) ─────────────────────────
          Text('Drop the answer here:',
              style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 13.px,
                  fontWeight: FontWeight.w600)),
          SizedBox(height: 10.px),

          ...controller.dragMatchItems.map((item) => Padding(
                padding: EdgeInsets.only(bottom: 12.px),
                child: _dropZone(item, isTablet),
              )),

          SizedBox(height: 16.px),

          // ── Draggable answers pool ──────────────────────────────
          if (controller.availableAnswers.isNotEmpty) ...[
            Text('Available answers:',
                style: TextStyle(
                    color: Colors.grey.shade700,
                    fontSize: 13.px,
                    fontWeight: FontWeight.w600)),
            SizedBox(height: 10.px),
            Wrap(
              spacing: 10.px,
              runSpacing: 10.px,
              children: controller.availableAnswers
                  .map((ans) => _draggableAnswer(ans, isTablet))
                  .toList(),
            ),
          ],
        ],
      );
    });
  }

  Widget _dropZone(DragMatchItem item, bool isTablet) {
    Color borderColor = Colors.grey.shade300;
    Color bgColor = _dropZoneDefault;
    IconData? statusIcon;
    Color? statusColor;

    if (item.isCorrect == true) {
      borderColor = _correctGreen;
      bgColor = _correctGreen.withOpacity(0.08);
      statusIcon = Icons.check_circle_rounded;
      statusColor = _correctGreen;
    } else if (item.isCorrect == false) {
      borderColor = _errorRed;
      bgColor = _errorRed.withOpacity(0.08);
      statusIcon = Icons.cancel_rounded;
      statusColor = _errorRed;
    } else if (item.userDroppedAnswer != null) {
      borderColor = progressColor;
      bgColor = progressColor.withOpacity(0.05);
    }

    return DragTarget<String>(
      onWillAcceptWithDetails: (_) => true,
      onAcceptWithDetails: (details) {
        controller.onAnswerDropped(item.id, details.data);
      },
      builder: (context, candidateData, rejectedData) {
        final isHovering = candidateData.isNotEmpty;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.all(isTablet ? 20.px : 16.px),
          decoration: BoxDecoration(
            color: isHovering ? progressColor.withOpacity(0.12) : bgColor,
            borderRadius: BorderRadius.circular(16.px),
            border: Border.all(
              color: isHovering ? progressColor : borderColor,
              width: isHovering ? 2.5 : 2.0,
              strokeAlign: BorderSide.strokeAlignInside,
            ),
            boxShadow: isHovering
                ? [
                    BoxShadow(
                        color: progressColor.withOpacity(0.2),
                        blurRadius: 12,
                        offset: const Offset(0, 4))
                  ]
                : [],
          ),
          child: item.userDroppedAnswer != null
              ? Row(
                  children: [
                    if (statusIcon != null) ...[
                      Icon(statusIcon, color: statusColor, size: 22),
                      SizedBox(width: 8.px),
                    ],
                    Expanded(
                      child: Text(
                        item.userDroppedAnswer!,
                        style: TextStyle(
                          color: item.isCorrect == false
                              ? _errorRed
                              : Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          decoration: item.isCorrect == false
                              ? TextDecoration.lineThrough
                              : null,
                          decorationColor: _errorRed,
                        ),
                      ),
                    ),
                    // Remove button
                    if (item.isCorrect == null || item.isCorrect == false)
                      GestureDetector(
                        onTap: () => controller.removeAnswerFromSlot(item.id),
                        child: Container(
                          padding: EdgeInsets.all(4.px),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey.shade200,
                          ),
                          child: Icon(Icons.close_rounded,
                              size: 16, color: Colors.grey.shade600),
                        ),
                      ),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isHovering
                          ? Icons.download_rounded
                          : Icons.drag_handle_rounded,
                      color: isHovering ? progressColor : Colors.grey.shade400,
                      size: 24,
                    ),
                    SizedBox(width: 8.px),
                    Text(
                      isHovering ? 'Release to drop' : 'Drag answer here',
                      style: TextStyle(
                        color:
                            isHovering ? progressColor : Colors.grey.shade400,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }

  Widget _draggableAnswer(String answer, bool isTablet) {
    // Determine color: alternate between positive and negative colors
    final idx = controller.availableAnswers.indexOf(answer);
    final baseColor = idx.isEven ? _positiveColor : _negativeColor;

    return Draggable<String>(
      data: answer,
      feedback: Material(
        color: Colors.transparent,
        child: Transform.rotate(
          angle: -0.02,
          child: Container(
            constraints: BoxConstraints(
                maxWidth: MediaQuery.of(Get.context!).size.width * 0.8),
            padding: EdgeInsets.all(isTablet ? 20.px : 16.px),
            decoration: BoxDecoration(
              color: baseColor,
              borderRadius: BorderRadius.circular(14.px),
              boxShadow: [
                BoxShadow(
                    color: baseColor.withOpacity(0.5),
                    blurRadius: 20,
                    offset: const Offset(0, 8)),
              ],
            ),
            child: Text(answer,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.none)),
          ),
        ),
      ),
      childWhenDragging: Container(
        padding: EdgeInsets.all(isTablet ? 18.px : 14.px),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(14.px),
          border: Border.all(
              color: Colors.grey.shade300,
              width: 1.5,
              strokeAlign: BorderSide.strokeAlignInside),
        ),
        child: Text(answer,
            style: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 16,
                fontWeight: FontWeight.w400)),
      ),
      child: Container(
        padding: EdgeInsets.all(isTablet ? 18.px : 14.px),
        decoration: BoxDecoration(
          color: baseColor.withOpacity(0.12),
          borderRadius: BorderRadius.circular(14.px),
          border: Border.all(color: baseColor.withOpacity(0.4), width: 1.5),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 8,
                offset: const Offset(0, 2)),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.drag_indicator_rounded, color: baseColor, size: 20),
            SizedBox(width: 8.px),
            Flexible(
              child: Text(answer,
                  style: TextStyle(
                      color: Colors.black87,
                      fontSize: 16,
                      fontWeight: FontWeight.w400)),
            ),
          ],
        ),
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  SPEECH-TO-TEXT SECTION
  // ──────────────────────────────────────────────────────────────────────
  Widget _speechSection(bool isTablet) {
    return Obx(() {
      controller.count.value;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── Target sentence to speak ──────────────────────────────
          Container(
            padding: EdgeInsets.all(isTablet ? 20.px : 16.px),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.px),
              border: Border.all(
                  color: _positiveColor.withOpacity(0.3), width: 1.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 8.px, vertical: 3.px),
                      decoration: BoxDecoration(
                        color: _positiveColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8.px),
                      ),
                      child: Text('🎯 Say this sentence:',
                          style: TextStyle(
                              color: _positiveColor,
                              fontSize: 11.px,
                              fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
                SizedBox(height: 10.px),
                Text(
                  controller.targetSentence.isNotEmpty
                      ? controller.targetSentence
                      : 'Loading...',
                  style: const TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),

          SizedBox(height: 20.px),

          // ── Microphone button ─────────────────────────────────────
          Center(
            child: GestureDetector(
              onTap: controller.speechChecked.value &&
                      !controller.speechIsCorrect.value
                  ? controller.resetSpeechForRetry
                  : controller.toggleListening,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: isTablet ? 100.px : 85.px,
                height: isTablet ? 100.px : 85.px,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: controller.isListening.value
                      ? _errorRed
                      : controller.speechChecked.value
                          ? (controller.speechIsCorrect.value
                              ? _correctGreen
                              : Colors.orange)
                          : progressColor,
                  boxShadow: [
                    BoxShadow(
                      color: (controller.isListening.value
                              ? _errorRed
                              : progressColor)
                          .withOpacity(0.35),
                      blurRadius: controller.isListening.value ? 24 : 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      controller.isListening.value
                          ? Icons.stop_rounded
                          : controller.speechChecked.value &&
                                  !controller.speechIsCorrect.value
                              ? Icons.refresh_rounded
                              : Icons.mic_rounded,
                      color: Colors.white,
                      size: isTablet ? 40.px : 34.px,
                    ),
                    SizedBox(height: 2.px),
                    Text(
                      controller.isListening.value
                          ? 'Stop'
                          : controller.speechChecked.value &&
                                  !controller.speechIsCorrect.value
                              ? 'Retry'
                              : 'Record',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 10.px,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Listening indicator ───────────────────────────────────
          if (controller.isListening.value) ...[
            SizedBox(height: 12.px),
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _PulsingDot(),
                  SizedBox(width: 8.px),
                  Text('Listening... Speak now',
                      style: TextStyle(
                          color: _errorRed,
                          fontSize: 14.px,
                          fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          ],

          SizedBox(height: 16.px),

          // ── Recognized text display ───────────────────────────────
          if (controller.recognizedText.value.isNotEmpty ||
              controller.recognizedWords.isNotEmpty)
            _recognizedTextCard(isTablet),

          // ── Attempt counter ───────────────────────────────────────
          if (controller.attemptCount.value > 0) ...[
            SizedBox(height: 10.px),
            Center(
              child: Text(
                'Attempt ${controller.attemptCount.value}/${controller.maxAttempts}',
                style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 12.px,
                    fontWeight: FontWeight.w400),
              ),
            ),
          ],

          // ── Correct answer reveal after max attempts ──────────────
          if (controller.speechChecked.value &&
              !controller.speechIsCorrect.value &&
              controller.attemptCount.value >= controller.maxAttempts) ...[
            SizedBox(height: 16.px),
            _correctAnswerReveal(isTablet),
          ],
        ],
      );
    });
  }

  Widget _recognizedTextCard(bool isTablet) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 20.px : 16.px),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.px),
        border: Border.all(
          color: controller.speechChecked.value
              ? (controller.speechIsCorrect.value ? _correctGreen : _errorRed)
              : Colors.grey.shade300,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                controller.speechChecked.value
                    ? (controller.speechIsCorrect.value
                        ? Icons.check_circle_rounded
                        : Icons.error_rounded)
                    : Icons.hearing_rounded,
                color: controller.speechChecked.value
                    ? (controller.speechIsCorrect.value
                        ? _correctGreen
                        : _errorRed)
                    : Colors.grey.shade500,
                size: 20,
              ),
              SizedBox(width: 6.px),
              Text(
                controller.speechChecked.value
                    ? (controller.speechIsCorrect.value
                        ? 'Perfect! ✅'
                        : 'Errors found — marked in red')
                    : 'Your recording:',
                style: TextStyle(
                    color: controller.speechChecked.value
                        ? (controller.speechIsCorrect.value
                            ? _correctGreen
                            : _errorRed)
                        : Colors.grey.shade600,
                    fontSize: 12.px,
                    fontWeight: FontWeight.w600),
              ),
            ],
          ),
          SizedBox(height: 10.px),

          // Word-by-word display with error highlighting
          if (controller.speechChecked.value &&
              controller.recognizedWords.isNotEmpty)
            Wrap(
              spacing: 4,
              runSpacing: 6,
              children: controller.recognizedWords.map((rw) {
                return Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 6.px, vertical: 3.px),
                  decoration: BoxDecoration(
                    color: rw.isError
                        ? _errorRed.withOpacity(0.12)
                        : _correctGreen.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(6.px),
                    border: Border.all(
                      color: rw.isError
                          ? _errorRed.withOpacity(0.4)
                          : _correctGreen.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    rw.word,
                    style: TextStyle(
                      color: rw.isError ? _errorRed : _correctGreen,
                      fontSize: 16,
                      fontWeight:
                          rw.isError ? FontWeight.w600 : FontWeight.w400,
                      decoration: rw.isError ? TextDecoration.underline : null,
                      decorationColor: _errorRed,
                      decorationStyle: TextDecorationStyle.wavy,
                    ),
                  ),
                );
              }).toList(),
            )
          else
            Text(
              controller.recognizedText.value,
              style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.w300),
            ),
        ],
      ),
    );
  }

  Widget _correctAnswerReveal(bool isTablet) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 20.px : 16.px),
      decoration: BoxDecoration(
        color: _correctGreen.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16.px),
        border: Border.all(color: _correctGreen.withOpacity(0.3), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.lightbulb_rounded,
                  color: Colors.orange, size: 18),
              SizedBox(width: 6.px),
              Text('Correct answer:',
                  style: TextStyle(
                      color: _correctGreen,
                      fontSize: 13.px,
                      fontWeight: FontWeight.w700)),
            ],
          ),
          SizedBox(height: 8.px),
          Text(
            controller.targetSentence,
            style: const TextStyle(
                color: Colors.black, fontSize: 18, fontWeight: FontWeight.w400),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  LESSON STATS ROW
  // ──────────────────────────────────────────────────────────────────────
  Widget _lessonStatsRow(bool isTablet) {
    return Obx(() {
      controller.count.value;
      final detail = controller.progressModel?.lessonsDetail
          .where((d) => d.lessonId.toString() == controller.lessonId)
          .firstOrNull;
      if (detail == null) return const SizedBox.shrink();

      return Container(
        padding: EdgeInsets.all(isTablet ? 18.px : 14.px),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.px),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('📊 Lesson Stats',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: isTablet ? 15.px : 14.px,
                    fontWeight: FontWeight.w700)),
            SizedBox(height: 10.px),
            Row(
              children: [
                _statChip('✅', '${detail.correctAnswers}', 'Correct',
                    Colors.green.shade400),
                SizedBox(width: 8.px),
                _statChip('❓', '${detail.questionsAnswered}', 'Answered',
                    progressColor),
                SizedBox(width: 8.px),
                _statChip(
                    '🎯',
                    '${detail.accuracyPercent?.toStringAsFixed(0)}%',
                    'Accuracy',
                    primaryColor),
                SizedBox(width: 8.px),
                _statChip(
                    '📈',
                    '${detail.completionPercent?.toStringAsFixed(0)}%',
                    'Done',
                    secondaryColor),
              ],
            ),
          ],
        ),
      );
    });
  }

  Widget _statChip(String emoji, String value, String label, Color color) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10.px),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12.px),
          border: Border.all(color: color.withOpacity(0.25), width: 1),
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 14)),
            SizedBox(height: 3.px),
            Text(value,
                style: const TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.w700)),
            Text(label,
                style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 9.px,
                    fontWeight: FontWeight.w400)),
          ],
        ),
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  BOTTOM BAR
  // ──────────────────────────────────────────────────────────────────────
  Widget _bottomBar(bool isTablet) {
    return SafeArea(
      child: Container(
        padding: EdgeInsets.fromLTRB(
            isTablet ? 30.px : 16.px, 12.px, isTablet ? 30.px : 16.px, 20.px),
        decoration: BoxDecoration(
          color: softWhiteNEw,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.07),
                blurRadius: 16,
                offset: const Offset(0, -4)),
          ],
        ),
        child: Obx(() {
          final loading =
              controller.isSubmitting.value || controller.showLoading.value;

          return Row(
            children: [
              Expanded(
                child: _ActionBtn(
                  text: 'Reset',
                  color: const Color(0xFFFF4D4D),
                  loading: loading,
                  icon: Icons.refresh_rounded,
                  onPressed: loading ? null : controller.resetLesson,
                ),
              ),
              SizedBox(width: 12.px),
              Expanded(
                flex: 2,
                child: _ActionBtn(
                  text: controller.isCompleted
                      ? 'Done ✓'
                      : controller.currentMode.value == QuizMode.dragMatch
                          ? (controller.matchChecked.value ? 'Next' : 'Check')
                          : controller.speechChecked.value
                              ? (controller.speechIsCorrect.value ||
                                      controller.attemptCount.value >=
                                          controller.maxAttempts
                                  ? 'Next'
                                  : 'Try Again')
                              : 'Submit',
                  color: const Color(0xFF00CED1),
                  loading: loading,
                  icon: controller.isCompleted
                      ? Icons.check_circle_rounded
                      : controller.currentMode.value == QuizMode.dragMatch
                          ? (controller.matchChecked.value
                              ? Icons.arrow_forward_rounded
                              : Icons.check_rounded)
                          : controller.speechChecked.value &&
                                  !controller.speechIsCorrect.value &&
                                  controller.attemptCount.value <
                                      controller.maxAttempts
                              ? Icons.mic_rounded
                              : Icons.arrow_forward_rounded,
                  onPressed: loading
                      ? null
                      : () {
                          // Handle retry flow for speech
                          if (controller.currentMode.value ==
                                  QuizMode.speechRecord &&
                              controller.speechChecked.value &&
                              !controller.speechIsCorrect.value &&
                              controller.attemptCount.value <
                                  controller.maxAttempts) {
                            controller.resetSpeechForRetry();
                            return;
                          }

                          // Handle drag match check first
                          if (controller.currentMode.value ==
                                  QuizMode.dragMatch &&
                              !controller.matchChecked.value) {
                            controller.checkDragMatchAnswers();
                            return;
                          }

                          controller.submitAndNext();
                        },
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  ACTION BUTTON
// ─────────────────────────────────────────────────────────────────────────────
class _ActionBtn extends StatelessWidget {
  final String text;
  final Color color;
  final bool loading;
  final IconData icon;
  final VoidCallback? onPressed;

  const _ActionBtn({
    required this.text,
    required this.color,
    required this.loading,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: onPressed == null ? color.withOpacity(0.4) : color,
          boxShadow: onPressed != null
              ? [
                  BoxShadow(
                      color: color.withOpacity(0.35),
                      blurRadius: 12,
                      offset: const Offset(0, 4)),
                ]
              : [],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onPressed,
            child: Center(
              child: loading
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                          strokeWidth: 2.2, color: Colors.white))
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(icon, color: Colors.white, size: 18),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(text,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w300)),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  PULSING DOT (listening indicator)
// ─────────────────────────────────────────────────────────────────────────────
class _PulsingDot extends StatefulWidget {
  @override
  State<_PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<_PulsingDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800))
      ..repeat(reverse: true);
    _anim = Tween<double>(begin: 0.4, end: 1.0).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _errorRed.withOpacity(_anim.value),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  BACKGROUND DECORATION
// ─────────────────────────────────────────────────────────────────────────────
class _BackgroundDecor extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -60,
          right: -60,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: primaryColor.withOpacity(0.15),
            ),
          ),
        ),
        Positioned(
          bottom: -80,
          left: -80,
          child: Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: progressColor.withOpacity(0.08),
            ),
          ),
        ),
      ],
    );
  }
}
