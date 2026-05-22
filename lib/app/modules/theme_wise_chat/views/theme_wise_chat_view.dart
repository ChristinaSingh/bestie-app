import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/text_styles.dart';
import '../../../data/apis/api_models/besties_models.dart';
import '../../../data/constants/icons_constant.dart';
import '../controllers/theme_wise_chat_controller.dart';

// ── theme emoji map ──────────────────────────────────────────────────────────
const _themeEmoji = {
  'first_meeting': '👋',
  'friendship': '🤝',
  'dating': '💕',
  'romantic': '❤️',
  'daily_life': '☀️',
  'argument': '🗣️',
  'apology': '🙏',
  'travel': '🗺️',
  'work': '💼',
  'hobby': '🎨',
  'food': '🍔',
  'weather': '🌤️',
  'general': '💬',
};

const _modeIcons = ['📚', '✍️', '💡', '🌊', '🎭'];
const _modeLabels = [
  'New Word',
  'New Sentence',
  'New Meaning',
  'Flow',
  'Dialog',
];
const _promptNumbers = [1, 2, 3, 4, 5];
const _modeHints = [
  'Choose a guided question…',
  'Practice a simple sentence…',
  'Ask for simple meaning…',
  'Type your message…',
  'Reply to continue dialog…',
];

class _StructuredReply {
  final String? newWord;
  final String? sentence;
  final String? meaning;
  final String reply;

  const _StructuredReply({
    required this.newWord,
    required this.sentence,
    required this.meaning,
    required this.reply,
  });

  bool get hasStructured =>
      (newWord?.isNotEmpty ?? false) ||
      (sentence?.isNotEmpty ?? false) ||
      (meaning?.isNotEmpty ?? false);
}

// ─────────────────────────────────────────────────────────────────────────────
class ThemeWiseChatView extends GetView<ThemeWiseChatController> {
  final String from;

  const ThemeWiseChatView({super.key, required this.from});

  double _chatFont(double base) => (base * controller.chatTextScale.value).px;

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<ThemeWiseChatController>()) {
      Get.put(ThemeWiseChatController());
    }

    return Scaffold(
      backgroundColor: softWhiteNEw,
      appBar: _appBar(context),
      body: Column(
        children: [
          _modeSelector(),
          Expanded(child: _body(context)),
          SafeArea(top: false, child: _inputBar(context)),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  APP BAR
  // ──────────────────────────────────────────────────────────────────────
  PreferredSizeWidget _appBar(BuildContext context) {
    return AppBar(
      backgroundColor: softWhiteNEw,
      surfaceTintColor: softWhiteNEw,
      elevation: 0.6,
      shadowColor: Colors.black12,
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          if (from != 'NAvBar')
            GestureDetector(
              onTap: Get.back,
              child: CommonWidgets.appIconsSvg(
                assetName: IconConstants.icBack,
                width: 30.px,
                height: 30.px,
              ),
            )
          else
            SizedBox(width: 0.px),
          // if (from != 'NAvBar') const Spacer() else SizedBox(width: 0.px),
          // CommonWidgets.appIcons(
          //   assetName: IconConstants.icLogoBlackHorizontal,
          //   width: ResponsiveSize.widthPercentage(context, 25),
          //   height: ResponsiveSize.heightPercentage(context, 6),
          // ),
          const Spacer(),
          Obx(
            () => GestureDetector(
              onTap: () => _showThemeSheet(context),
              child: Container(
                padding:
                    EdgeInsets.symmetric(horizontal: 10.px, vertical: 6.px),
                decoration: BoxDecoration(
                  color: progressColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20.px),
                  border: Border.all(
                    color: progressColor.withOpacity(0.35),
                    width: 1.2,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _themeEmoji[controller.selectedTheme.value] ?? '💬',
                      style: TextStyle(fontSize: 13.px),
                    ),
                    SizedBox(width: 4.px),
                    Text(
                      controller.selectedThemeName.value,
                      style: TextStyle(
                        color: progressColor,
                        fontSize: 12.px,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: 2.px),
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 14,
                      color: progressColor,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Spacer(),
          _textScaleToggle(),
          const Spacer(),
          _overflowMenu(context),
        ],
      ),
    );
  }

  Widget _textScaleToggle() {
    return Obx(
      () => GestureDetector(
        onTap: controller.cycleTextScale,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 6.px),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18.px),
            border: Border.all(color: progressColor.withOpacity(0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.format_size_rounded,
                size: 14.px,
                color: progressColor,
              ),
              SizedBox(width: 4.px),
              Text(
                controller.textScaleLabel.substring(0, 1),
                style: TextStyle(
                  fontFamily: 'poppinsLight',
                  color: progressColor,
                  fontSize: 11.px,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _overflowMenu(BuildContext context) {
    return Obx(() {
      controller.count.value;
      return PopupMenuButton<int>(
        icon:
            const Icon(Icons.more_vert_rounded, color: Colors.black, size: 26),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        color: primary3Color,
        onSelected: (v) {
          if (v == 0) _showProgressSheet(context);
          if (v == 1) _showHistorySheet(context);
          if (v == 2) _confirmClear(context);
          if (v == 3) controller.restartGuidedLearning();
          if (v == 4) controller.toggleDebugPanelVisibility();
        },
        itemBuilder: (_) => [
          _popupItem(0, Icons.bar_chart_rounded, progressColor, 'My Progress'),
          _popupDivider(),
          _popupItem(1, Icons.history_rounded, secondaryColor, 'Chat History'),
          _popupDivider(),
          _popupItem(
              2, Icons.delete_outline_rounded, Colors.redAccent, 'Clear Chat'),
          _popupDivider(),
          _popupItem(3, Icons.replay_circle_filled_rounded, progressColor,
              'Restart Learning'),
          _popupDivider(),
          _popupItem(
            4,
            controller.showDebugPanel.value
                ? Icons.bug_report_rounded
                : Icons.bug_report_outlined,
            Colors.orange.shade700,
            controller.showDebugPanel.value
                ? 'Hide Debug Panel'
                : 'Show Debug Panel',
          ),
        ],
      );
    });
  }

  PopupMenuItem<int> _popupItem(
      int value, IconData icon, Color iconColor, String label) {
    return PopupMenuItem<int>(
      value: value,
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 18),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  PopupMenuItem<int> _popupDivider() => PopupMenuItem<int>(
        enabled: false,
        padding: EdgeInsets.zero,
        height: 1,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 12),
          child: Divider(
            height: 0.8,
            thickness: 0.8,
            color: Colors.grey.shade300,
          ),
        ),
      );

  // ──────────────────────────────────────────────────────────────────────
  //  MODE SELECTOR
  // ──────────────────────────────────────────────────────────────────────
  Widget _modeSelector() {
    return Container(
      color: softWhiteNEw,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 50.px,
            child: Obx(() {
              controller.count.value;
              return ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 12.px),
                itemCount: _modeLabels.length,
                itemBuilder: (_, i) {
                  final selected = controller.selectedPromptNumber.value ==
                      _promptNumbers[i];
                  return GestureDetector(
                    onTap: () => controller.selectMode(
                        _promptNumbers[i], _modeLabels[i]),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: EdgeInsets.symmetric(
                          horizontal: 4.px, vertical: 8.px),
                      padding: EdgeInsets.symmetric(
                          horizontal: 14.px, vertical: 4.px),
                      decoration: BoxDecoration(
                        color: selected ? primaryColor : Colors.transparent,
                        borderRadius: BorderRadius.circular(20.px),
                        border: Border.all(
                          color: selected ? primaryColor : Colors.grey.shade300,
                          width: 1.5,
                        ),
                        boxShadow: selected
                            ? [
                                BoxShadow(
                                  color: primaryColor.withOpacity(0.35),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                )
                              ]
                            : [],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(_modeIcons[i],
                              style: TextStyle(fontSize: 13.px)),
                          SizedBox(width: 4.px),
                          Text(
                            _modeLabels[i],
                            style: TextStyle(
                              color: selected ? Colors.black : Colors.black87,
                              fontSize: 13.px,
                              fontWeight:
                                  selected ? FontWeight.w700 : FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
          Obx(
            () => controller.isGuidedLearning.value
                ? Container(
                    width: double.infinity,
                    padding:
                        EdgeInsets.symmetric(horizontal: 14.px, vertical: 6.px),
                    margin: EdgeInsets.only(
                        bottom: 6.px, left: 12.px, right: 12.px),
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(12.px),
                      border: Border.all(color: primaryColor.withOpacity(0.45)),
                    ),
                    child: Row(
                      children: [
                        Text('🧭', style: TextStyle(fontSize: 14.px)),
                        SizedBox(width: 6.px),
                        Expanded(
                          child: Text(
                            'Guided learning is active. Follow suggested questions step by step.',
                            style: TextStyle(
                              fontFamily: 'poppinsLight',
                              color: Colors.black87,
                              fontSize: 11.px,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          Divider(height: 0.5, thickness: 0.5, color: Colors.grey.shade200),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  BODY
  // ──────────────────────────────────────────────────────────────────────
  Widget _body(BuildContext context) {
    return Obx(() {
      controller.count.value;

      if (controller.isInitializing.value) {
        return const Center(
          child:
              CircularProgressIndicator(strokeWidth: 2, color: progressColor),
        );
      }

      if (controller.messages.isEmpty && !controller.isLoading.value) {
        return _emptyState();
      }

      return Column(
        children: [
          if (controller.isGuidedLearning.value)
            controller.showJourneyLevelBox.value
                ? _journeyCard()
                : _journeyCardHiddenBar(),
          if (controller.isDialogMode.value &&
              controller.dialogProgress.value != null &&
              controller.dialogProgress.value!.totalSteps > 0)
            _dialogProgressBar(controller.dialogProgress.value!),
          if (controller.suggestedQuestions.isNotEmpty)
            _suggestedQuestionsTopPanel(),
          if (controller.showDebugPanel.value) _debugPanel(),
          Expanded(
            child: Obx(
              () => ListView.builder(
                controller: controller.scrollController,
                padding: EdgeInsets.only(top: 8.px, bottom: 10.px),
                itemCount: controller.messages.length +
                    (controller.isLoading.value ? 1 : 0),
                itemBuilder: (ctx, idx) {
                  if (controller.isLoading.value &&
                      idx == controller.messages.length) {
                    return _typingBubble();
                  }
                  return _messageItem(ctx, controller.messages[idx]);
                },
              ),
            ),
          ),
          Obx(() {
            if (!controller.showProgressCard.value ||
                controller.latestProgress.value == null) {
              return const SizedBox.shrink();
            }
            return _progressCard(controller.latestProgress.value!);
          }),
        ],
      );
    });
  }

  Widget _journeyCard() {
    return Obx(() {
      final item = controller.activeLearningItem.value;
      final story = controller.activeStoryBeat.value;

      return Container(
        margin: EdgeInsets.fromLTRB(12.px, 8.px, 12.px, 6.px),
        padding: EdgeInsets.all(12.px),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14.px),
          border: Border.all(color: primaryColor.withOpacity(0.5), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    controller.guidedHeaderTitle,
                    style: TextStyle(
                      fontFamily: 'poppinsLight',
                      color: Colors.black,
                      fontSize: 14.px,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: controller.toggleJourneyLevelBoxVisibility,
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 7.px, vertical: 4.px),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14.px),
                      border: Border.all(
                          color: progressColor.withOpacity(0.28), width: 1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.visibility_off_rounded,
                          size: 12.px,
                          color: progressColor,
                        ),
                        SizedBox(width: 4.px),
                        Text(
                          'Hide',
                          style: TextStyle(
                            fontFamily: 'poppinsLight',
                            color: progressColor,
                            fontSize: 10.px,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 6.px),
                if (controller.isJourneyComplete)
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 8.px, vertical: 3.px),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(10.px),
                      border: Border.all(color: Colors.green.shade300),
                    ),
                    child: Text(
                      'Completed',
                      style: TextStyle(
                        fontFamily: 'poppinsLight',
                        color: Colors.green.shade700,
                        fontSize: 10.px,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 4.px),
            Text(
              controller.guidedHeaderSubtitle,
              style: TextStyle(
                fontFamily: 'poppinsLight',
                color: Colors.grey.shade600,
                fontSize: 11.px,
                fontWeight: FontWeight.w300,
              ),
            ),
            SizedBox(height: 8.px),
            ClipRRect(
              borderRadius: BorderRadius.circular(4.px),
              child: LinearProgressIndicator(
                value: controller.guidedProgress,
                backgroundColor: Colors.grey.shade200,
                valueColor: const AlwaysStoppedAnimation<Color>(progressColor),
                minHeight: 6,
              ),
            ),
            if (story != null) ...[
              SizedBox(height: 8.px),
              Text(
                'Story: ${story.title}',
                style: TextStyle(
                  fontFamily: 'poppinsLight',
                  color: Colors.black87,
                  fontSize: 11.px,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 2.px),
              Text(
                story.context,
                style: TextStyle(
                  fontFamily: 'poppinsLight',
                  color: Colors.grey.shade600,
                  fontSize: 10.5.px,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
            if (item != null) ...[
              SizedBox(height: 10.px),
              _learningSplitCard(
                newWord: item.newWord,
                sentence: item.sentence,
                meaning: item.meaning,
              ),
            ],
          ],
        ),
      );
    });
  }

  Widget _journeyCardHiddenBar() {
    return Container(
      margin: EdgeInsets.fromLTRB(12.px, 8.px, 12.px, 6.px),
      padding: EdgeInsets.symmetric(horizontal: 12.px, vertical: 10.px),
      decoration: BoxDecoration(
        color: const Color(0xfff4fbf9),
        borderRadius: BorderRadius.circular(12.px),
        border: Border.all(color: progressColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.school_rounded, size: 14.px, color: progressColor),
          SizedBox(width: 6.px),
          Expanded(
            child: Text(
              'Level box hidden',
              style: TextStyle(
                fontFamily: 'poppinsLight',
                color: Colors.black87,
                fontSize: 11.2.px,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          GestureDetector(
            onTap: controller.toggleJourneyLevelBoxVisibility,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 9.px, vertical: 4.px),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14.px),
                border: Border.all(color: progressColor.withOpacity(0.32)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.visibility_rounded,
                      size: 12.px, color: progressColor),
                  SizedBox(width: 4.px),
                  Text(
                    'Show',
                    style: TextStyle(
                      fontFamily: 'poppinsLight',
                      color: progressColor,
                      fontSize: 10.2.px,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _debugPanel() {
    return Container(
      margin: EdgeInsets.fromLTRB(12.px, 2.px, 12.px, 6.px),
      padding: EdgeInsets.fromLTRB(10.px, 8.px, 10.px, 8.px),
      decoration: BoxDecoration(
        color: const Color(0xfffff8ef),
        borderRadius: BorderRadius.circular(12.px),
        border: Border.all(color: Colors.orange.withOpacity(0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.bug_report_rounded,
                  size: 14.px, color: Colors.orange.shade700),
              SizedBox(width: 6.px),
              Expanded(
                child: Text(
                  'API Debug Panel',
                  style: TextStyle(
                    fontFamily: 'poppinsLight',
                    color: Colors.black87,
                    fontSize: 11.6.px,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              GestureDetector(
                onTap: controller.clearDebugLogs,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14.px),
                    border: Border.all(color: Colors.orange.withOpacity(0.35)),
                  ),
                  child: Text(
                    'Clear',
                    style: TextStyle(
                      fontFamily: 'poppinsLight',
                      color: Colors.orange.shade700,
                      fontSize: 10.px,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 6.px),
              GestureDetector(
                onTap: controller.toggleDebugPanelVisibility,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14.px),
                    border: Border.all(color: Colors.orange.withOpacity(0.35)),
                  ),
                  child: Text(
                    'Hide',
                    style: TextStyle(
                      fontFamily: 'poppinsLight',
                      color: Colors.orange.shade700,
                      fontSize: 10.px,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 6.px),
          if (controller.debugResponseLogs.isEmpty)
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 8.px),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.px),
                border: Border.all(color: Colors.orange.withOpacity(0.22)),
              ),
              child: Text(
                'No API logs yet. Send a message to capture request/response.',
                style: TextStyle(
                  fontFamily: 'poppinsLight',
                  color: Colors.black54,
                  fontSize: 10.4.px,
                  fontWeight: FontWeight.w300,
                ),
              ),
            )
          else
            Container(
              constraints: BoxConstraints(maxHeight: 170.px),
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: controller.debugResponseLogs.length,
                separatorBuilder: (_, __) => SizedBox(height: 6.px),
                itemBuilder: (_, index) {
                  final item = controller.debugResponseLogs[index];
                  return Container(
                    width: double.infinity,
                    padding:
                        EdgeInsets.symmetric(horizontal: 8.px, vertical: 8.px),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10.px),
                      border: Border.all(color: Colors.orange.withOpacity(0.2)),
                    ),
                    child: SelectableText(
                      item,
                      style: TextStyle(
                        fontFamily: 'monospace',
                        color: Colors.black87,
                        fontSize: 10.px,
                        height: 1.35,
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  EMPTY STATE
  // ──────────────────────────────────────────────────────────────────────
  Widget _emptyState() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 24.px, vertical: 32.px),
      child: Column(
        children: [
          _botAvatarLarge(),
          SizedBox(height: 16.px),
          Obx(
            () => Text(
              "Hi! I'm ${controller.botName.value}",
              style: MyTextStyle.whiteStyle18.copyWith(
                fontSize: 22.px,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ),
          SizedBox(height: 6.px),
          Obx(
            () => Text(
              _getEmptySubtitle(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'poppinsLight',
                color: Colors.grey.shade600,
                fontSize: 15.px,
                fontWeight: FontWeight.w300,
                height: 1.5,
              ),
            ),
          ),
          SizedBox(height: 16.px),
          Obx(
            () => Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () =>
                        controller.startGuidedLearning(resetProgress: true),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 12.px),
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(14.px),
                        boxShadow: [
                          BoxShadow(
                            color: primaryColor.withOpacity(0.35),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          )
                        ],
                      ),
                      child: Text(
                        'Start Learning',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14.px,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10.px),
                Expanded(
                  child: GestureDetector(
                    onTap: controller.journeyProgress.value.started
                        ? controller.resumeGuidedLearning
                        : null,
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 12.px),
                      decoration: BoxDecoration(
                        color: controller.journeyProgress.value.started
                            ? progressColor
                            : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(14.px),
                      ),
                      child: Text(
                        'Resume',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: controller.journeyProgress.value.started
                              ? Colors.white
                              : Colors.grey.shade500,
                          fontSize: 14.px,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.px),
          Obx(() {
            final suggestions = controller.suggestedQuestions.isNotEmpty
                ? controller.suggestedQuestions
                : [
                    'Hi! How are you?',
                    'Teach me a new English word',
                    'Start a simple dialog with me',
                    'Correct my sentence kindly',
                  ];

            return GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              crossAxisSpacing: 12.px,
              mainAxisSpacing: 12.px,
              childAspectRatio: 2.4,
              physics: const NeverScrollableScrollPhysics(),
              children: suggestions
                  .take(4)
                  .map(
                    (text) => GestureDetector(
                      onTap: () =>
                          controller.useSuggestedQuestion(text, autoSend: true),
                      child: Container(
                        decoration: BoxDecoration(
                          color: primary3Color,
                          borderRadius: BorderRadius.circular(14.px),
                          border: Border.all(
                            color: primaryColor.withOpacity(0.45),
                            width: 1.4,
                          ),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 8.px),
                        child: Center(
                          child: Text(
                            text,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'poppinsLight',
                              color: Colors.black,
                              fontSize: 12.px,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            );
          }),
        ],
      ),
    );
  }

  String _getEmptySubtitle() {
    if (controller.isGuidedLearning.value) {
      return 'You are in a step-by-step path:\nWord -> Sentence -> Dialog -> Advanced.';
    }

    switch (controller.selectedPromptNumber.value) {
      case 1:
        return 'I will teach one new English word\nwith every message.';
      case 2:
        return 'Practice beginner-friendly\nsentences step by step.';
      case 3:
        return 'Ask me about meaning with\nvery simple explanations.';
      case 5:
        return 'Practice a full conversation\nwith clear story continuity.';
      default:
        return 'Chat in ${controller.selectedThemeName.value} mode.\nI will keep English simple for you.';
    }
  }

  // ──────────────────────────────────────────────────────────────────────
  //  TYPING BUBBLE
  // ──────────────────────────────────────────────────────────────────────
  Widget _typingBubble() {
    return Padding(
      padding:
          EdgeInsets.only(left: 12.px, right: 60.px, top: 4.px, bottom: 8.px),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _botAvatar(),
          SizedBox(width: 8.px),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.px, vertical: 14.px),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
                bottomRight: Radius.circular(18),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                )
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                3,
                (i) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                      color: progressColor, shape: BoxShape.circle),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  MESSAGE ITEM
  // ──────────────────────────────────────────────────────────────────────
  Widget _messageItem(BuildContext context, ChatMessage msg) {
    final isUser = msg.sender == 'user';
    final structured = _parseStructuredReply(msg.message);

    return Padding(
      padding: EdgeInsets.only(bottom: 4.px),
      child: Column(
        crossAxisAlignment:
            isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: isUser ? 48.px : 12.px,
              right: isUser ? 12.px : 48.px,
              top: 4.px,
            ),
            child: Row(
              mainAxisAlignment:
                  isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (!isUser) ...[
                  _botAvatar(),
                  SizedBox(width: 8.px),
                ],
                Flexible(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 14.px, vertical: 11.px),
                    decoration: BoxDecoration(
                      color: isUser ? primaryColor : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(18),
                        topRight: const Radius.circular(18),
                        bottomRight: Radius.circular(isUser ? 4 : 18),
                        bottomLeft: Radius.circular(isUser ? 18 : 4),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(isUser ? 0.09 : 0.06),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        )
                      ],
                    ),
                    child: isUser
                        ? SelectableText(
                            msg.message,
                            style: TextStyle(
                              fontFamily: 'poppinsLight',
                              color: Colors.black,
                              fontSize: _chatFont(15.2),
                              fontWeight: FontWeight.w300,
                              height: 1.55,
                            ),
                          )
                        : _botMessageContent(structured, msg.message),
                  ),
                ),
              ],
            ),
          ),
          if (!isUser && msg.modeUsed != null && msg.modeUsed!.isNotEmpty)
            Padding(
              padding: EdgeInsets.only(left: 52.px, top: 4.px),
              child: Container(
                padding:
                    EdgeInsets.symmetric(horizontal: 8.px, vertical: 2.5.px),
                decoration: BoxDecoration(
                  color: progressColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10.px),
                ),
                child: Text(
                  '${_modeIcon(msg.modeUsed!)} ${msg.modeUsed}',
                  style: TextStyle(
                    fontFamily: 'poppinsLight',
                    color: progressColor,
                    fontSize: _chatFont(10.5),
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
            ),
          if (!isUser && msg.correction != null && msg.correction!.isNotEmpty)
            Padding(
              padding: EdgeInsets.only(right: 12.px, left: 48.px, top: 6.px),
              child: Container(
                padding:
                    EdgeInsets.symmetric(horizontal: 12.px, vertical: 8.px),
                decoration: BoxDecoration(
                  color: progressColor.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12.px),
                  border: Border.all(color: progressColor.withOpacity(0.28)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('💡', style: TextStyle(fontSize: 13.px)),
                    SizedBox(width: 6.px),
                    Flexible(
                      child: Text(
                        'Helpful tip: ${msg.correction}',
                        style: TextStyle(
                          fontFamily: 'poppinsLight',
                          color: progressColor,
                          fontSize: _chatFont(13.2),
                          fontWeight: FontWeight.w300,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          SizedBox(height: 2.px),
        ],
      ),
    );
  }

  Widget _botMessageContent(_StructuredReply parsed, String fallbackMessage) {
    if (!parsed.hasStructured) {
      return SelectableText(
        fallbackMessage,
        style: TextStyle(
          fontFamily: 'poppinsLight',
          color: Colors.black,
          fontSize: _chatFont(15.2),
          fontWeight: FontWeight.w300,
          height: 1.55,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _learningSplitCard(
          newWord: parsed.newWord ?? '-',
          sentence: parsed.sentence ?? '-',
          meaning: parsed.meaning ?? '-',
          compact: true,
        ),
        if (parsed.reply.trim().isNotEmpty) ...[
          SizedBox(height: 8.px),
          SelectableText(
            parsed.reply,
            style: TextStyle(
              fontFamily: 'poppinsLight',
              color: Colors.black87,
              fontSize: _chatFont(13.8),
              fontWeight: FontWeight.w300,
              height: 1.5,
            ),
          ),
        ],
      ],
    );
  }

  _StructuredReply _parseStructuredReply(String rawMessage) {
    String? newWord;
    String? sentence;
    String? meaning;
    final replyLines = <String>[];

    final lines = rawMessage.split('\n');
    for (final line in lines) {
      final normalized = line.trim();
      final lower = normalized.toLowerCase();

      if (lower.startsWith('new word:')) {
        newWord = normalized.substring('new word:'.length).trim();
      } else if (lower.startsWith('sentence:')) {
        sentence = normalized.substring('sentence:'.length).trim();
      } else if (lower.startsWith('meaning:')) {
        meaning = normalized.substring('meaning:'.length).trim();
      } else if (lower.startsWith('reply:')) {
        replyLines.add(normalized.substring('reply:'.length).trim());
      } else if (normalized.isNotEmpty) {
        replyLines.add(normalized);
      }
    }

    return _StructuredReply(
      newWord: newWord,
      sentence: sentence,
      meaning: meaning,
      reply: replyLines.join('\n').trim(),
    );
  }

  Widget _learningSplitCard({
    required String newWord,
    required String sentence,
    required String meaning,
    bool compact = false,
  }) {
    final labelStyle = TextStyle(
      fontFamily: 'poppinsLight',
      color: progressColor,
      fontSize: _chatFont(compact ? 10.2 : 10.8),
      fontWeight: FontWeight.w700,
    );

    final valueStyle = TextStyle(
      fontFamily: 'poppinsLight',
      color: Colors.black,
      fontSize: _chatFont(compact ? 11.5 : 12.2),
      fontWeight: FontWeight.w300,
      height: 1.35,
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 10.px, vertical: 8.px),
      decoration: BoxDecoration(
        color: progressColor.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10.px),
        border: Border.all(color: progressColor.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('New Word', style: labelStyle),
          Text(newWord, style: valueStyle),
          SizedBox(height: 6.px),
          Text('Sentence', style: labelStyle),
          Text(sentence, style: valueStyle),
          SizedBox(height: 6.px),
          Text('Meaning', style: labelStyle),
          Text(meaning, style: valueStyle),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  PROGRESS CARD (inline, above input bar)
  // ──────────────────────────────────────────────────────────────────────
  Widget _progressCard(ChatProgressModel p) {
    return Container(
      margin: EdgeInsets.fromLTRB(12.px, 4.px, 12.px, 8.px),
      padding: EdgeInsets.symmetric(horizontal: 16.px, vertical: 12.px),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [progressColor, Color(0xff0b5a5c)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16.px),
        boxShadow: [
          BoxShadow(
            color: progressColor.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('🎯', style: TextStyle(fontSize: 14)),
              SizedBox(width: 6.px),
              Expanded(
                child: Text(
                  p.confidenceLabel,
                  style: TextStyle(
                    fontFamily: 'poppinsLight',
                    color: Colors.white,
                    fontSize: 13.px,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => controller.showProgressCard.value = false,
                child: const Icon(Icons.close_rounded,
                    color: Colors.white54, size: 16),
              ),
            ],
          ),
          SizedBox(height: 8.px),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: (p.confidenceScore / 100).clamp(0.0, 1.0),
              backgroundColor: Colors.white24,
              valueColor: const AlwaysStoppedAnimation<Color>(primaryColor),
              minHeight: 6,
            ),
          ),
          SizedBox(height: 10.px),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _pStat('✅', '${p.accuracyRate.toInt()}%', 'Accuracy'),
              _pStat('💬', '${p.totalMessages}', 'Msgs'),
              _pStat('📚', '${p.wordsLearned}', 'Words'),
              _pStat('✍️', '${p.sentencesImproved}', 'Sentences'),
              _pStat('🎭', '${p.dialogsCompleted}', 'Dialogs'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _pStat(String e, String v, String l) => Column(
        children: [
          Text(e, style: TextStyle(fontSize: 12.px)),
          Text(
            v,
            style: TextStyle(
              fontFamily: 'poppinsLight',
              color: Colors.white,
              fontSize: 13.px,
              fontWeight: FontWeight.w300,
            ),
          ),
          Text(
            l,
            style: TextStyle(
              fontFamily: 'poppinsLight',
              color: Colors.white60,
              fontSize: 10.px,
              fontWeight: FontWeight.w300,
            ),
          ),
        ],
      );

  // ──────────────────────────────────────────────────────────────────────
  //  DIALOG PROGRESS BAR
  // ──────────────────────────────────────────────────────────────────────
  Widget _dialogProgressBar(DialogProgressModel dp) {
    return Container(
      margin: EdgeInsets.fromLTRB(12.px, 8.px, 12.px, 4.px),
      padding: EdgeInsets.symmetric(horizontal: 14.px, vertical: 10.px),
      decoration: BoxDecoration(
        color: primary3Color,
        borderRadius: BorderRadius.circular(14.px),
        border: Border.all(color: primaryColor.withOpacity(0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('🎭', style: TextStyle(fontSize: 13.px)),
              SizedBox(width: 6.px),
              Expanded(
                child: Text(
                  'Dialog – Step ${dp.currentStep} of ${dp.totalSteps}',
                  style: TextStyle(
                    fontFamily: 'poppinsLight',
                    color: Colors.black,
                    fontSize: 13.px,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
              if (dp.completed)
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 8.px, vertical: 3.px),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(10.px),
                  ),
                  child: Text(
                    'Done ✓',
                    style: TextStyle(
                      fontFamily: 'poppinsLight',
                      color: Colors.white,
                      fontSize: 11.px,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 6.px),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: (dp.progressPercentage / 100).clamp(0.0, 1.0),
              backgroundColor: Colors.grey.shade200,
              valueColor: const AlwaysStoppedAnimation<Color>(primaryColor),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }

  String _shortQuestion(String value, {int max = 42}) {
    final trimmed = value.trim();
    if (trimmed.length <= max) return trimmed;
    return '${trimmed.substring(0, max).trimRight()}...';
  }

  Widget _suggestedQuestionsTopPanel() {
    final topSuggestions =
        controller.suggestedQuestions.take(3).toList(growable: false);

    return Container(
      margin: EdgeInsets.fromLTRB(12.px, 2.px, 12.px, 4.px),
      padding: EdgeInsets.fromLTRB(10.px, 8.px, 10.px, 8.px),
      decoration: BoxDecoration(
        color: const Color(0xfff7fcfb),
        borderRadius: BorderRadius.circular(12.px),
        border: Border.all(color: progressColor.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome_rounded,
                  size: 13.px, color: progressColor),
              SizedBox(width: 6.px),
              Expanded(
                child: Text(
                  'Suggested Questions',
                  style: TextStyle(
                    fontFamily: 'poppinsLight',
                    color: Colors.black87,
                    fontSize: 11.2.px,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              GestureDetector(
                onTap: controller.toggleSuggestedQuestionsVisibility,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14.px),
                    border: Border.all(color: progressColor.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        controller.showSuggestedQuestions.value
                            ? Icons.visibility_off_rounded
                            : Icons.visibility_rounded,
                        size: 12.px,
                        color: progressColor,
                      ),
                      SizedBox(width: 4.px),
                      Text(
                        controller.showSuggestedQuestions.value
                            ? 'Hide'
                            : 'Show',
                        style: TextStyle(
                          fontFamily: 'poppinsLight',
                          color: progressColor,
                          fontSize: 10.px,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 6.px),
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 200),
            crossFadeState: controller.showSuggestedQuestions.value
                ? CrossFadeState.showFirst
                : CrossFadeState.showSecond,
            firstChild: Row(
              children: List.generate(topSuggestions.length, (index) {
                final suggestion = topSuggestions[index];
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: index == topSuggestions.length - 1 ? 0 : 6.px,
                    ),
                    child: GestureDetector(
                      onTap: () => controller.useSuggestedQuestion(
                        suggestion,
                        autoSend: true,
                      ),
                      child: Container(
                        height: 34.px,
                        padding: EdgeInsets.symmetric(horizontal: 10.px),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16.px),
                          border: Border.all(
                              color: progressColor.withOpacity(0.34)),
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            _shortQuestion(suggestion, max: 28),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'poppinsLight',
                              color: progressColor,
                              fontSize: _chatFont(10.2),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
            secondChild: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: topSuggestions.isEmpty
                        ? null
                        : () => controller.useSuggestedQuestion(
                              topSuggestions.first,
                              autoSend: false,
                            ),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 10.px, vertical: 7.px),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14.px),
                        border:
                            Border.all(color: progressColor.withOpacity(0.28)),
                      ),
                      child: Text(
                        topSuggestions.isEmpty
                            ? 'Suggestions are hidden'
                            : _shortQuestion(
                                'Quick: ${topSuggestions.first}',
                                max: 40,
                              ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'poppinsLight',
                          color: Colors.black54,
                          fontSize: 10.2.px,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  INPUT BAR
  // ──────────────────────────────────────────────────────────────────────
  Widget _inputBar(BuildContext context) {
    return Obx(() {
      controller.count.value;
      final hasText = controller.messageController.text.trim().isNotEmpty;
      final modeIdx = _promptNumbers
          .indexOf(controller.selectedPromptNumber.value)
          .clamp(0, 4);

      return SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: EdgeInsets.symmetric(horizontal: 14.px, vertical: 6.px),
              padding: EdgeInsets.symmetric(horizontal: 16.px),
              height: 58.px,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30.px),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.09),
                    blurRadius: 18,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller.messageController,
                      style: TextStyle(
                        fontFamily: 'poppinsLight',
                        fontSize: _chatFont(15.2),
                        fontWeight: FontWeight.w300,
                        color: Colors.black,
                      ),
                      onChanged: (_) => controller.increment(),
                      onSubmitted: (_) {
                        if (hasText) controller.sendMessage();
                      },
                      textInputAction: TextInputAction.send,
                      decoration: InputDecoration(
                        hintText: _modeHints[modeIdx],
                        hintStyle: TextStyle(
                          fontFamily: 'poppinsLight',
                          fontSize: _chatFont(14.7),
                          fontWeight: FontWeight.w300,
                          color: Colors.grey.shade400,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.px),
                  GestureDetector(
                    onTap: hasText ? controller.sendMessage : null,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: hasText ? primaryColor : Colors.grey.shade200,
                      ),
                      child: Icon(Icons.send_rounded,
                          color: Colors.black87, size: 20),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  // ──────────────────────────────────────────────────────────────────────
  //  BOTTOM SHEETS
  // ──────────────────────────────────────────────────────────────────────

  void _showThemeSheet(BuildContext context) => showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        builder: (_) => _ThemeSheet(controller: controller),
      );

  void _showProgressSheet(BuildContext context) => showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        builder: (_) => _ProgressSheet(controller: controller),
      );

  void _showHistorySheet(BuildContext context) => showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        builder: (_) => _HistorySheet(controller: controller),
      );

  void _confirmClear(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: primary3Color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text(
          'Clear Chat',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        content: const Text(
          'Are you sure you want to clear all chat messages?',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w400),
        ),
        actions: [
          TextButton(
            onPressed: Navigator.of(context).pop,
            child: const Text(
              'Cancel',
              style:
                  TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
            ),
          ),
          TextButton(
            onPressed: () {
              controller.clearChat();
              Navigator.of(context).pop();
            },
            child: const Text(
              'Clear',
              style: TextStyle(
                  color: Colors.redAccent, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  HELPERS
  // ──────────────────────────────────────────────────────────────────────

  Widget _botAvatar() => Obx(
        () => Container(
          width: 32.px,
          height: 32.px,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [primaryColor, progressColor],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: Text(
              controller.botInitial.value,
              style: TextStyle(
                color: Colors.white,
                fontSize: 15.px,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      );

  Widget _botAvatarLarge() => Obx(
        () => Container(
          width: 80.px,
          height: 80.px,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [primaryColor, progressColor],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: Text(
              controller.botInitial.value,
              style: TextStyle(
                color: Colors.white,
                fontSize: 38.px,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
      );

  String _modeIcon(String mode) {
    switch (mode.toLowerCase()) {
      case 'new word':
        return '📚';
      case 'new sentence':
        return '✍️';
      case 'new meaning':
        return '💡';
      case 'flow':
        return '🌊';
      case 'dialog':
      case 'dialog practice':
        return '🎭';
      default:
        return '💬';
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  HISTORY SHEET
// ─────────────────────────────────────────────────────────────────────────────
class _HistorySheet extends StatefulWidget {
  final ThemeWiseChatController controller;

  const _HistorySheet({required this.controller});

  @override
  State<_HistorySheet> createState() => _HistorySheetState();
}

class _HistorySheetState extends State<_HistorySheet> {
  late String _selectedTheme;

  @override
  void initState() {
    super.initState();
    final current = widget.controller.selectedTheme.value;
    final available = widget.controller.themesWithHistory;
    _selectedTheme = available.contains(current) && available.isNotEmpty
        ? current
        : (available.isNotEmpty ? available.first : current);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.80,
      decoration: BoxDecoration(
        color: softWhiteNEw,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          _handle(),
          SizedBox(height: 14.px),

          // ── Header ─────────────────────────────────────────────────
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.px),
            child: Row(
              children: [
                Text('Chat History',
                    style: MyTextStyle.whiteStyle18.copyWith(
                        fontSize: 18.px,
                        fontWeight: FontWeight.w700,
                        color: Colors.black)),
                const Spacer(),
                Obx(() => widget.controller.isLoadingHistory.value
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: progressColor))
                    : GestureDetector(
                        onTap: () async {
                          await widget.controller.fetchHistory();
                          setState(() {});
                        },
                        child: Container(
                          padding: EdgeInsets.all(6.px),
                          decoration: BoxDecoration(
                            color: progressColor.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.refresh_rounded,
                              color: progressColor, size: 18),
                        ),
                      )),
              ],
            ),
          ),

          SizedBox(height: 4.px),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.px),
            child: Obx(() => Text(
                  '${widget.controller.totalHistoryCount.value} total messages across all themes',
                  style: TextStyle(
                      fontFamily: 'poppinsLight',
                      color: Colors.grey.shade500,
                      fontSize: 13.px,
                      fontWeight: FontWeight.w300),
                )),
          ),
          SizedBox(height: 12.px),

          // ── Theme filter chips ─────────────────────────────────────
          Obx(() {
            final themes = widget.controller.themesWithHistory;
            if (themes.isEmpty) return const SizedBox.shrink();
            return SizedBox(
              height: 36.px,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16.px),
                itemCount: themes.length,
                itemBuilder: (_, i) {
                  final t = themes[i];
                  final selected = _selectedTheme == t;
                  final msgCount =
                      widget.controller.historyByTheme[t]?.length ?? 0;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedTheme = t),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      margin: EdgeInsets.only(right: 8.px),
                      padding: EdgeInsets.symmetric(
                          horizontal: 12.px, vertical: 6.px),
                      decoration: BoxDecoration(
                        color: selected ? primaryColor : primary3Color,
                        borderRadius: BorderRadius.circular(20.px),
                        border: Border.all(
                            color: selected ? primaryColor : Colors.transparent,
                            width: 1.5),
                        boxShadow: selected
                            ? [
                                BoxShadow(
                                    color: primaryColor.withOpacity(0.3),
                                    blurRadius: 6,
                                    offset: const Offset(0, 2))
                              ]
                            : [],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(_themeEmoji[t] ?? '💬',
                              style: TextStyle(fontSize: 12.px)),
                          SizedBox(width: 4.px),
                          Text(
                            _themeLabel(t),
                            style: TextStyle(
                              fontFamily: 'poppinsLight',
                              color: selected
                                  ? Colors.black
                                  : Colors.grey.shade600,
                              fontSize: 12.px,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          SizedBox(width: 4.px),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 5.px, vertical: 1.px),
                            decoration: BoxDecoration(
                              color: selected
                                  ? Colors.black.withOpacity(0.12)
                                  : progressColor.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(8.px),
                            ),
                            child: Text('$msgCount',
                                style: TextStyle(
                                    fontFamily: 'poppinsLight',
                                    fontSize: 10.px,
                                    fontWeight: FontWeight.w300,
                                    color: selected
                                        ? Colors.black
                                        : progressColor)),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          }),

          SizedBox(height: 10.px),
          Divider(height: 0.5, thickness: 0.5, color: Colors.grey.shade200),

          // ── Message list ───────────────────────────────────────────
          Expanded(
            child: Obx(() {
              if (widget.controller.isLoadingHistory.value) {
                return const Center(
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: progressColor));
              }

              final msgs =
                  widget.controller.historyByTheme[_selectedTheme] ?? [];

              if (msgs.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('💬', style: TextStyle(fontSize: 40.px)),
                      SizedBox(height: 12.px),
                      Text('No history for this theme yet',
                          style: TextStyle(
                              fontFamily: 'poppinsLight',
                              color: Colors.black87,
                              fontSize: 15.px,
                              fontWeight: FontWeight.w300)),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding:
                    EdgeInsets.symmetric(horizontal: 16.px, vertical: 12.px),
                itemCount: msgs.length,
                itemBuilder: (_, i) => _historyBubble(msgs[i], context),
              );
            }),
          ),

          // ── Load into chat CTA ─────────────────────────────────────
          Padding(
            padding: EdgeInsets.fromLTRB(16.px, 8.px, 16.px, 20.px),
            child: GestureDetector(
              onTap: () {
                widget.controller.selectTheme(
                  _selectedTheme,
                  _themeLabel(_selectedTheme),
                );
                Navigator.pop(context);
              },
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 14.px),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                      colors: [progressColor, Color(0xff0a5254)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(16.px),
                  boxShadow: [
                    BoxShadow(
                        color: progressColor.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 3))
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(_themeEmoji[_selectedTheme] ?? '💬',
                        style: TextStyle(fontSize: 16.px)),
                    SizedBox(width: 8.px),
                    Text(
                      'Continue in ${_themeLabel(_selectedTheme)}',
                      style: TextStyle(
                          fontFamily: 'poppinsLight',
                          color: Colors.white,
                          fontSize: 15.px,
                          fontWeight: FontWeight.w300),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _historyBubble(ChatMessage msg, BuildContext context) {
    final isUser = msg.sender == 'user';
    return Padding(
      padding: EdgeInsets.only(bottom: 8.px),
      child: Row(
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUser) ...[
            // ── Small bot avatar in history with name initial ──
            Obx(() => Container(
                  width: 28.px,
                  height: 28.px,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                        colors: [primaryColor, progressColor],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight),
                  ),
                  child: Center(
                      child: Text(
                    widget.controller.botInitial.value,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 13.px,
                        fontWeight: FontWeight.w700),
                  )),
                )),
            SizedBox(width: 6.px),
          ],
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                  maxWidth: MediaQuery.sizeOf(context).width * 0.68),
              padding: EdgeInsets.symmetric(horizontal: 12.px, vertical: 9.px),
              decoration: BoxDecoration(
                color: isUser ? primaryColor : Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomRight: Radius.circular(isUser ? 4 : 16),
                  bottomLeft: Radius.circular(isUser ? 16 : 4),
                ),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 6,
                      offset: const Offset(0, 2))
                ],
              ),
              child: Text(
                msg.message,
                style: TextStyle(
                    fontFamily: 'poppinsLight',
                    color: Colors.black,
                    fontSize: 15.px,
                    fontWeight: FontWeight.w300,
                    height: 1.5),
              ),
            ),
          ),
          if (isUser) SizedBox(width: 6.px),
        ],
      ),
    );
  }

  String _themeLabel(String key) =>
      key.replaceAll('_', ' ').split(' ').map((w) {
        if (w.isEmpty) return w;
        return w[0].toUpperCase() + w.substring(1);
      }).join(' ');
}

// ─────────────────────────────────────────────────────────────────────────────
//  THEME SHEET
// ─────────────────────────────────────────────────────────────────────────────
class _ThemeSheet extends StatelessWidget {
  final ThemeWiseChatController controller;

  const _ThemeSheet({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.65,
      decoration: BoxDecoration(
        color: softWhiteNEw,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          _handle(),
          SizedBox(height: 14.px),
          Text('Choose a Theme',
              style: MyTextStyle.whiteStyle18.copyWith(
                  fontSize: 18.px,
                  fontWeight: FontWeight.w700,
                  color: Colors.black)),
          SizedBox(height: 4.px),
          Text('Select a conversation topic',
              style: TextStyle(
                  fontFamily: 'poppinsLight',
                  color: Colors.grey.shade500,
                  fontSize: 14.px,
                  fontWeight: FontWeight.w300)),
          SizedBox(height: 16.px),
          Expanded(
            child: Obx(() {
              if (controller.themes.isEmpty) {
                return const Center(
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: progressColor));
              }
              return GridView.builder(
                padding:
                    EdgeInsets.symmetric(horizontal: 16.px, vertical: 4.px),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12.px,
                  mainAxisSpacing: 12.px,
                  childAspectRatio: 1.5,
                ),
                itemCount: controller.themes.length,
                itemBuilder: (_, i) {
                  final t = controller.themes[i];
                  final selected = controller.selectedTheme.value == t.key;
                  final emoji = _themeEmoji[t.key] ?? '💬';
                  final hasHistory =
                      controller.historyByTheme.containsKey(t.key);

                  return GestureDetector(
                    onTap: () {
                      controller.selectTheme(t.key, t.name);
                      Navigator.pop(context);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        color: selected ? primaryColor : primary3Color,
                        borderRadius: BorderRadius.circular(16.px),
                        border: Border.all(
                            color: selected ? primaryColor : Colors.transparent,
                            width: 2),
                        boxShadow: selected
                            ? [
                                BoxShadow(
                                    color: primaryColor.withOpacity(0.4),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2))
                              ]
                            : [],
                      ),
                      child: Stack(
                        children: [
                          Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(emoji, style: TextStyle(fontSize: 24.px)),
                                SizedBox(height: 5.px),
                                Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 4.px),
                                  child: Text(
                                    t.shortName,
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                        fontFamily: 'poppinsLight',
                                        color: Colors.black,
                                        fontSize: 11.px,
                                        fontWeight: FontWeight.w300),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (hasHistory)
                            Positioned(
                              top: 6.px,
                              right: 6.px,
                              child: Container(
                                width: 7.px,
                                height: 7.px,
                                decoration: BoxDecoration(
                                  color: selected
                                      ? Colors.black.withOpacity(0.4)
                                      : progressColor,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
          SizedBox(height: 12.px),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  PROGRESS SHEET
// ─────────────────────────────────────────────────────────────────────────────
class _ProgressSheet extends StatelessWidget {
  final ThemeWiseChatController controller;

  const _ProgressSheet({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.72,
      decoration: BoxDecoration(
        color: softWhiteNEw,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          _handle(),
          SizedBox(height: 14.px),
          Text('My Progress',
              style: MyTextStyle.whiteStyle18.copyWith(
                  fontSize: 18.px,
                  fontWeight: FontWeight.w700,
                  color: Colors.black)),
          SizedBox(height: 16.px),
          Expanded(
            child: Obx(() {
              final p = controller.latestProgress.value;
              final a = controller.latestAssessment.value;
              if (p == null && a == null) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('🌱', style: TextStyle(fontSize: 52.px)),
                      SizedBox(height: 16.px),
                      Text('Start chatting to see\nyour progress!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontFamily: 'poppinsLight',
                              color: Colors.grey.shade500,
                              fontSize: 17.px,
                              fontWeight: FontWeight.w300,
                              height: 1.6)),
                    ],
                  ),
                );
              }
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.px),
                child: Column(
                  children: [
                    if (p != null) _progressCard(p, context),
                    if (p != null) SizedBox(height: 16.px),
                    if (a != null) _assessmentCard(a, context),
                    SizedBox(height: 20.px),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _progressCard(ChatProgressModel p, BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.px),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
            colors: [progressColor, Color(0xff0b5a5c)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(20.px),
        boxShadow: [
          BoxShadow(
              color: progressColor.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // ── Bot avatar with name initial in progress sheet ──
              Obx(() => Container(
                    width: 48.px,
                    height: 48.px,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.18)),
                    child: Center(
                        child: Text(
                      controller.botInitial.value,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 22.px,
                          fontWeight: FontWeight.w800),
                    )),
                  )),
              SizedBox(width: 12.px),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Obx(() => Text(controller.botName.value,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 15.px,
                          fontWeight: FontWeight.w700))),
                  Text(p.confidenceLabel,
                      style: TextStyle(
                          fontFamily: 'poppinsLight',
                          color: Colors.white70,
                          fontSize: 13.px,
                          fontWeight: FontWeight.w300)),
                ],
              ),
            ],
          ),
          SizedBox(height: 14.px),
          Text('Confidence Score',
              style: TextStyle(
                  fontFamily: 'poppinsLight',
                  color: Colors.white70,
                  fontSize: 12.px,
                  fontWeight: FontWeight.w300)),
          SizedBox(height: 6.px),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: (p.confidenceScore / 100).clamp(0.0, 1.0),
                    backgroundColor: Colors.white24,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(primaryColor),
                    minHeight: 8,
                  ),
                ),
              ),
              SizedBox(width: 8.px),
              Text('${p.confidenceScore}/100',
                  style: TextStyle(
                      fontFamily: 'poppinsLight',
                      color: Colors.white,
                      fontSize: 13.px,
                      fontWeight: FontWeight.w300)),
            ],
          ),
          SizedBox(height: 16.px),
          Row(children: [
            _stat('💬', 'Messages', '${p.totalMessages}'),
            _stat('✅', 'Accuracy', '${p.accuracyRate.toInt()}%'),
            _stat('📚', 'Words', '${p.wordsLearned}'),
            _stat('🎭', 'Dialogs', '${p.dialogsCompleted}'),
          ]),
          SizedBox(height: 12.px),
          Row(children: [
            _stat('✍️', 'Sentences', '${p.sentencesImproved}'),
            _stat('💡', 'Meanings', '${p.meaningsLearned}'),
            _stat('❌', 'Corrections', '${p.totalCorrections}'),
            const Spacer(),
          ]),
          if (p.lastActive.isNotEmpty) ...[
            SizedBox(height: 12.px),
            Text('🕒 Last active: ${p.lastActive}',
                style: TextStyle(
                    fontFamily: 'poppinsLight',
                    color: Colors.white60,
                    fontSize: 11.px,
                    fontWeight: FontWeight.w300)),
          ],
        ],
      ),
    );
  }

  Widget _stat(String e, String l, String v) => Expanded(
        child: Column(children: [
          Text(e, style: const TextStyle(fontSize: 15)),
          SizedBox(height: 3.px),
          Text(v,
              style: TextStyle(
                  fontFamily: 'poppinsLight',
                  color: Colors.white,
                  fontSize: 15.px,
                  fontWeight: FontWeight.w300)),
          Text(l,
              style: TextStyle(
                  fontFamily: 'poppinsLight',
                  color: Colors.white60,
                  fontSize: 10.px,
                  fontWeight: FontWeight.w300)),
        ]),
      );

  Widget _assessmentCard(AssessmentModel a, BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.px),
      decoration: BoxDecoration(
        color: primary3Color,
        borderRadius: BorderRadius.circular(20.px),
        border: Border.all(color: primaryColor.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('📊', style: TextStyle(fontSize: 18.px)),
              SizedBox(width: 8.px),
              Text('Latest Assessment',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 15.px,
                      fontWeight: FontWeight.w700)),
              const Spacer(),
              Container(
                padding:
                    EdgeInsets.symmetric(horizontal: 10.px, vertical: 4.px),
                decoration: BoxDecoration(
                    color: progressColor,
                    borderRadius: BorderRadius.circular(12.px)),
                child: Text(a.assessedLevel.toUpperCase(),
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 10.px,
                        fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          if (a.assessedAt.isNotEmpty) ...[
            SizedBox(height: 4.px),
            Text('Assessed: ${a.assessedAt}',
                style: TextStyle(
                    fontFamily: 'poppinsLight',
                    color: Colors.grey.shade500,
                    fontSize: 12.px,
                    fontWeight: FontWeight.w300)),
          ],
          SizedBox(height: 14.px),
          _bar('Grammar', a.grammarScore),
          SizedBox(height: 10.px),
          _bar('Vocabulary', a.vocabularyScore),
          SizedBox(height: 10.px),
          _bar('Fluency', a.fluencyScore),
          SizedBox(height: 10.px),
          _bar('Overall', a.overallScore, highlight: true),
          if (a.feedback.isNotEmpty) ...[
            SizedBox(height: 14.px),
            Container(
              padding: EdgeInsets.all(10.px),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(10.px),
                border: Border.all(color: Colors.green.shade200),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('💚', style: TextStyle(fontSize: 14)),
                  SizedBox(width: 6.px),
                  Expanded(
                      child: Text(a.feedback,
                          style: TextStyle(
                              fontFamily: 'poppinsLight',
                              color: Colors.green.shade800,
                              fontSize: 14.px,
                              fontWeight: FontWeight.w300,
                              height: 1.4))),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _bar(String label, double score, {bool highlight = false}) =>
      Row(children: [
        SizedBox(
            width: 80.px,
            child: Text(label,
                style: TextStyle(
                    fontFamily: 'poppinsLight',
                    color: Colors.grey.shade700,
                    fontSize: 13.px,
                    fontWeight: FontWeight.w300))),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: (score / 100).clamp(0.0, 1.0),
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(
                  highlight ? secondaryColor : primaryColor),
              minHeight: 8,
            ),
          ),
        ),
        SizedBox(width: 8.px),
        Text('${score.toInt()}',
            style: TextStyle(
                fontFamily: 'poppinsLight',
                color: Colors.black,
                fontSize: 13.px,
                fontWeight: FontWeight.w300)),
      ]);
}

// ─────────────────────────────────────────────────────────────────────────────
//  SHARED HANDLE
// ─────────────────────────────────────────────────────────────────────────────
Widget _handle() => Container(
      margin: const EdgeInsets.only(top: 12),
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(2),
      ),
    );
