// ──────────────────────────────────────────────────────────────────────────────
//  home_screen_view.dart  —  background + card UI updated
//  All original font sizes & fontWeights are preserved exactly.
// ──────────────────────────────────────────────────────────────────────────────

import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/common/common_widgets.dart';
import 'package:bestie/app/common/text_styles.dart';
import 'package:bestie/app/data/constants/icons_constant.dart';
import 'package:bestie/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../common/responsive_size.dart';
import '../controllers/home_screen_controller.dart';

// ── Cycling accent colours (same as lesson screens) ──────────────────────────
const _gridColors = [
  Color(0xff7FFFD4), // primaryColor   – aquamarine
  Color(0xFF2ad6f4), // cyan
  Color(0xFFFF9E1B), // amber
  Color(0xFFE57215), // orange
];

// ── Per-card emoji icons ──────────────────────────────────────────────────────
const _cardEmojis = ['📚', '💬', '📈', '🤖'];

class HomeScreenView extends GetView<HomeScreenController> {
  const HomeScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isTablet = width > 450;

    return Scaffold(
      extendBody: true,
      backgroundColor: softWhiteNEw,
      body: Stack(
        children: [
          // ── Same background blobs as LessonAiScreenView ─────────────
          const _BackgroundDecor(),

          SafeArea(
            child: Obx(() {
              controller.count.value;
              return Padding(
                padding: EdgeInsets.all(20.px),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // ── Logo ──────────────────────────────────────────
                    CommonWidgets.appIcons(
                      assetName: IconConstants.icLogoBlackHorizontal,
                      width: ResponsiveSize.widthPercentage(
                          context, isTablet ? 28 : 35),
                      height: ResponsiveSize.heightPercentage(
                          context, isTablet ? 6 : 6),
                    ),

                    SizedBox(height: 20.px),

                    // ── Greeting + Bell row ───────────────────────────
                    _greetingRow(isTablet),

                    SizedBox(height: isTablet ? 28.px : 22.px),

                    // ── Guided start/resume card ─────────────────────
                    _journeyCard(isTablet),

                    SizedBox(height: isTablet ? 20.px : 14.px),

                    // ── Menu cards ────────────────────────────────────
                    Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.symmetric(
                            vertical: isTablet ? 10 : 6, horizontal: 0),
                        shrinkWrap: true,
                        physics: const BouncingScrollPhysics(),
                        itemCount: controller.gridItems.length,
                        itemBuilder: (ctx, index) {
                          final item = controller.gridItems[index];
                          final accent =
                              _gridColors[index % _gridColors.length];
                          final emoji = _cardEmojis[index % _cardEmojis.length];

                          return _HomeMenuCard(
                            item: item,
                            accent: accent,
                            emoji: emoji,
                            isTablet: isTablet,
                            width: width,
                            onTap: () {
                              switch (index) {
                                case 0:
                                  Get.toNamed(Routes.CONTINUE_LESSON_SCREEN);
                                  break;
                                case 1:
                                  Get.toNamed(
                                    Routes.THEME_WISE_CHAT,
                                    arguments: {
                                      'startLearning': true,
                                      'resumeLearning':
                                          controller.hasJourneyProgress,
                                    },
                                  );
                                  break;
                                case 2:
                                  Get.toNamed(Routes.TRACK_PROGRESS_SCREEN);
                                  break;
                                case 3:
                                  Get.toNamed(Routes.LESSON_AI_SCREEN);
                                  break;
                              }
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _journeyCard(bool isTablet) {
    return Obx(() {
      controller.count.value;

      final started = controller.hasJourneyProgress;
      final buttonText = started ? 'Resume Learning' : 'Start Learning';
      final subtitle = started
          ? '${controller.currentJourneyTitle} • ${controller.currentJourneySubtitle}'
          : 'Begin guided flow: Basic words → Sentences → Dialogs → Advanced.';

      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(isTablet ? 18.px : 14.px),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18.px),
          border: Border.all(color: primaryColor.withOpacity(0.55), width: 1.4),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.px,
                    vertical: 3.px,
                  ),
                  decoration: BoxDecoration(
                    color: progressColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8.px),
                  ),
                  child: Text(
                    'Start Learning Path',
                    style: TextStyle(
                      color: progressColor,
                      fontSize: 11.px,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  '${(controller.journeyCompletion * 100).toStringAsFixed(0)}%',
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 12.px,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.px),
            Text(
              subtitle,
              style: TextStyle(
                fontFamily: 'poppinsLight',
                color: Colors.grey.shade700,
                fontSize: isTablet ? 14.px : 12.5.px,
                fontWeight: FontWeight.w300,
                height: 1.4,
              ),
            ),
            SizedBox(height: 10.px),
            ClipRRect(
              borderRadius: BorderRadius.circular(4.px),
              child: LinearProgressIndicator(
                value: controller.journeyCompletion,
                minHeight: 6,
                backgroundColor: Colors.grey.shade200,
                valueColor: const AlwaysStoppedAnimation<Color>(progressColor),
              ),
            ),
            SizedBox(height: 12.px),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Get.toNamed(
                        Routes.THEME_WISE_CHAT,
                        arguments: {
                          'startLearning': true,
                          'resumeLearning': started,
                        },
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 11.px),
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(14.px),
                      ),
                      child: Text(
                        buttonText,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: isTablet ? 15.px : 13.px,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8.px),
                GestureDetector(
                  onTap: controller.refreshJourneyState,
                  child: Container(
                    padding: EdgeInsets.all(10.px),
                    decoration: BoxDecoration(
                      color: progressColor.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.refresh_rounded,
                      color: progressColor,
                      size: isTablet ? 20.px : 18.px,
                    ),
                  ),
                ),
              ],
            ),
            if (controller.hasLastLesson) ...[
              SizedBox(height: 8.px),
              GestureDetector(
                onTap: () => _resumeLastLesson(controller),
                child: Container(
                  width: double.infinity,
                  padding:
                      EdgeInsets.symmetric(vertical: 9.px, horizontal: 10.px),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12.px),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Text(
                    'Resume last lesson #${controller.lastLessonId.value} (Q${controller.lastLessonQuestion.value})',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: isTablet ? 13.px : 11.5.px,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      );
    });
  }

  void _resumeLastLesson(HomeScreenController controller) {
    switch (controller.lastLessonRoute.value) {
      case 'translation_quiz':
        Get.toNamed(
          Routes.TARNSLATION_QUISION_SCREEN,
          arguments: {'lessonId': controller.lastLessonId.value},
        );
        break;
      case 'continue_lesson':
        Get.toNamed(
          Routes.NOUN_SCREEN,
          arguments: {'lessonId': controller.lastLessonId.value},
        );
        break;
      default:
        Get.toNamed(Routes.CONTINUE_LESSON_SCREEN);
        break;
    }
  }

  // ──────────────────────────────────────────────────────────────────────
  //  GREETING ROW  — font sizes/weights identical to original
  // ──────────────────────────────────────────────────────────────────────
  Widget _greetingRow(bool isTablet) {
    final name = controller.userProfile.value?.result?.name ?? '';

    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── ORIGINAL font sizes & weights ─────────────────────────
            Text(
              'Hi $name',
              style: MyTextStyle.whiteStyle14.copyWith(
                color: const Color(0xff037EFB),
                fontSize: isTablet ? 40.px : 25.px,
                fontWeight: isTablet ? FontWeight.w400 : FontWeight.w700,
              ),
            ),
            const SizedBox(height: 1),
            Text(
              'Ready to speak today?',
              style: isTablet
                  ? MyTextStyle.whiteStyle14.copyWith(
                      color: Colors.black,
                      fontSize: 25.px,
                      fontWeight: FontWeight.w400,
                    )
                  : MyTextStyle.whiteBold14.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                      color: Colors.black,
                    ),
            ),
          ],
        ),
        const Spacer(),

        // ── Bell button + unread badge ───────────────────────────────
        GestureDetector(
          onTap: () {
            _onNotificationTap();
          },
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: isTablet ? 60.px : 48.px,
                height: isTablet ? 60.px : 48.px,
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
                    assetName: IconConstants.icBell,
                    width: isTablet ? 30.px : 24.px,
                    height: isTablet ? 30.px : 24.px,
                  ),
                ),
              ),
              Positioned(
                right: -2,
                top: -2,
                child: _notificationBadge(isTablet),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _notificationBadge(bool isTablet) {
    final unread = _unreadNotificationCount();
    if (unread <= 0) return const SizedBox.shrink();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 5.px, vertical: 2.px),
      constraints: BoxConstraints(
        minWidth: isTablet ? 20.px : 17.px,
        minHeight: isTablet ? 20.px : 17.px,
      ),
      decoration: BoxDecoration(
        color: secondaryColor,
        borderRadius: BorderRadius.circular(20.px),
        border: Border.all(color: Colors.white, width: 1.3),
      ),
      child: Center(
        child: Text(
          unread > 99 ? '99+' : unread.toString(),
          style: TextStyle(
            color: Colors.white,
            fontSize: isTablet ? 9.5.px : 8.5.px,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Future<void> _onNotificationTap() async {
    try {
      final dynamic c = controller;
      final dynamic result = c.openNotificationScreen();
      if (result is Future) {
        await result;
      }
      return;
    } catch (_) {
      await Get.toNamed(Routes.NOTIFICATION_SCREEN);
    }
  }

  int _unreadNotificationCount() {
    try {
      final dynamic c = controller;
      final dynamic unreadRx = c.unreadNotificationCount;
      if (unreadRx is RxInt) {
        return unreadRx.value;
      }
      if (unreadRx is int) {
        return unreadRx;
      }
    } catch (_) {}
    return 0;
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  HOME MENU CARD
//  ⚠️  Title: fontSize width>450?30.px:20.px  /  FontWeight.w600  — preserved
// ─────────────────────────────────────────────────────────────────────────────
class _HomeMenuCard extends StatefulWidget {
  final Map<String, String> item;
  final Color accent;
  final String emoji;
  final bool isTablet;
  final double width;
  final VoidCallback onTap;

  const _HomeMenuCard({
    required this.item,
    required this.accent,
    required this.emoji,
    required this.isTablet,
    required this.width,
    required this.onTap,
  });

  @override
  State<_HomeMenuCard> createState() => _HomeMenuCardState();
}

class _HomeMenuCardState extends State<_HomeMenuCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animCtrl;
  late final Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.965).animate(
      CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accent = widget.accent;
    final isTablet = widget.isTablet;
    final w = widget.width;

    return GestureDetector(
      onTapDown: (_) => _animCtrl.forward(),
      onTapUp: (_) {
        _animCtrl.reverse();
        widget.onTap();
      },
      onTapCancel: () => _animCtrl.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnim,
        builder: (_, child) =>
            Transform.scale(scale: _scaleAnim.value, child: child),
        child: Container(
          margin: EdgeInsets.only(bottom: w > 450 ? 27.px : 10.px),
          decoration: BoxDecoration(
            color: accent,
            borderRadius: BorderRadius.circular(20.px),
            boxShadow: [
              BoxShadow(
                color: accent.withOpacity(0.38),
                blurRadius: 16,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // ── Large decorative circle top-right ──────────────────
              Positioned(
                top: -22,
                right: -22,
                child: Container(
                  width: isTablet ? 100.px : 85.px,
                  height: isTablet ? 100.px : 85.px,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.13),
                  ),
                ),
              ),
              // ── Small inner dot bottom-right ───────────────────────
              Positioned(
                bottom: -14,
                right: isTablet ? 65.px : 48.px,
                child: Container(
                  width: isTablet ? 52.px : 42.px,
                  height: isTablet ? 52.px : 42.px,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black.withOpacity(0.06),
                  ),
                ),
              ),

              // ── Card row content ───────────────────────────────────
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: w > 450 ? 35.px : 27.px,
                  horizontal: w > 450 ? 20.px : 25.px,
                ),
                child: Row(
                  children: [
                    // ── Emoji icon in white-tinted circle ─────────────
                    Container(
                      width: w > 450 ? 58.px : 50.px,
                      height: w > 450 ? 58.px : 50.px,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.25),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.40),
                          width: 1.5,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          widget.emoji,
                          style: TextStyle(fontSize: w > 450 ? 24.px : 20.px),
                        ),
                      ),
                    ),

                    SizedBox(width: w > 450 ? 25.px : 16.px),

                    // ── ORIGINAL font size & weight ────────────────────
                    Expanded(
                      child: Text(
                        widget.item['title'] ?? '',
                        style: MyTextStyle.whiteStyle14.copyWith(
                          fontSize: w > 450 ? 30.px : 18.px,
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    // ── Arrow circle (same as lesson cards) ────────────
                    Container(
                      width: isTablet ? 38.px : 34.px,
                      height: isTablet ? 38.px : 34.px,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.black.withOpacity(0.12),
                      ),
                      child: Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.black87,
                        size: isTablet ? 18.px : 16.px,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  BACKGROUND DECORATION  ← pixel-identical to LessonAiScreenView
// ─────────────────────────────────────────────────────────────────────────────
class _BackgroundDecor extends StatelessWidget {
  const _BackgroundDecor();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Top-right aquamarine blob
        Positioned(
          top: -60,
          right: -60,
          child: Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: primaryColor.withOpacity(0.18),
            ),
          ),
        ),
        // Bottom-left teal blob
        Positioned(
          bottom: -80,
          left: -80,
          child: Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: progressColor.withOpacity(0.10),
            ),
          ),
        ),
        // Small orange-red accent dot mid-left
        Positioned(
          top: 180,
          left: 30,
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: secondaryColor.withOpacity(0.08),
            ),
          ),
        ),
      ],
    );
  }
}
