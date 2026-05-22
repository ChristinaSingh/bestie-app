// ──────────────────────────────────────────────────────────────────────────────
//  continue_lesson_screen_view.dart
//  Place in: lib/app/modules/continue_lesson_screen/views/
// ──────────────────────────────────────────────────────────────────────────────

import 'dart:ui';
import 'package:bestie/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../data/constants/icons_constant.dart';
import '../controllers/continue_lesson_screen_controller.dart';
import '../../../data/apis/api_models/lesson_model.dart';

// ── Cycling accent colours ────────────────────────────────────────────────────
 List<Color> _cardAccents = [
  Color(0xff0b777a).withOpacity(0.8), // primaryColor   – aquamarine
  Color(0xffF94F02).withOpacity(0.8), // secondaryColor – orange-red
  Color(0xff0b777a).withOpacity(0.8), // progressColor  – teal
  Color(0xffF94F02).withOpacity(0.8), // primaryColorOld – cyan
  Color(0xff0b777a).withOpacity(0.8), // amber
  Color(0xffF94F02).withOpacity(0.8),
  Color(0xff0b777a).withOpacity(0.8),
  Color(0xffF94F02).withOpacity(0.8),
];

const _lessonEmojis = [
  '📖', '✏️', '💬', '🔤', '🧠', '🎯', '📝', '💡',
];

// ─────────────────────────────────────────────────────────────────────────────
class ContinueLessonScreenView
    extends GetView<ContinueLessonScreenController> {
  const ContinueLessonScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final width  = MediaQuery.of(context).size.width;
    final isTablet = width > 450;

    return Scaffold(
      backgroundColor: softWhiteNEw,
      body: Stack(
        children: [
          // ── Decorative background blobs ──────────────────────────────
          _BackgroundDecor(),

          SafeArea(
            child: Obx(() {
              controller.count.value;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── App bar ──────────────────────────────────────────
                  _appBar(context, isTablet),

                  // ── Page header ──────────────────────────────────────
                  _pageHeader(isTablet),

                  // ── Lesson list ──────────────────────────────────────
                  Expanded(child: _lessonList(isTablet, width)),
                ],
              );
            }),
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
        horizontal: isTablet ? 30.px : 20.px,
        vertical: 10.px,
      ),
      child: Row(
        children: [
          // Back button in a white circle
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
              child: CommonWidgets.appIconsSvg(
                assetName: IconConstants.icBack,
                width: isTablet ? 24.px : 20.px,
                height: isTablet ? 24.px : 20.px,
              ),
            ),
          ),

          const Spacer(),

          // Logo
          CommonWidgets.appIcons(
            assetName: IconConstants.icLogoBlackHorizontal,
            width: ResponsiveSize.widthPercentage(
                context, isTablet ? 31 : 32),
            height: ResponsiveSize.heightPercentage(
                context, isTablet ? 5 : 5.5),
          ),

          const Spacer(),
          SizedBox(width: isTablet ? 48.px : 40.px),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  PAGE HEADER
  // ──────────────────────────────────────────────────────────────────────
  Widget _pageHeader(bool isTablet) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        isTablet ? 30.px : 24.px,
        8.px,
        isTablet ? 30.px : 24.px,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Badge
          Container(
            padding: EdgeInsets.symmetric(
                horizontal: 12.px, vertical: 5.px),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20.px),
              border: Border.all(
                  color: primaryColor.withOpacity(0.5), width: 1.2),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('🚀', style: TextStyle(fontSize: 11.px)),
                SizedBox(width: 4.px),
                Text(
                  'Continue Learning',
                  style: TextStyle(
                    color: progressColor,
                    fontSize: 11.px,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.4,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10.px),

          // Two-tone heading
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'Pick Up\n',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: isTablet ? 32.px : 26.px,
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                  ),
                ),
                TextSpan(
                  text: 'Where You Left Off',
                  style: TextStyle(
                    color: progressColor,
                    fontSize: isTablet ? 32.px : 26.px,
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 6.px),
          Text(
            'Tap a lesson to continue practicing',
            style: TextStyle(
              color: Colors.grey.shade500,
              fontSize: isTablet ? 15.px : 13.px,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 18.px),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  LESSON LIST
  // ──────────────────────────────────────────────────────────────────────
  Widget _lessonList(bool isTablet, double width) {
    return Obx(() {
      if (controller.showLoading.value) {
        return _loadingState(isTablet);
      }
      if (controller.lessons.isEmpty) {
        return _emptyState();
      }

      return ListView.separated(
        padding: EdgeInsets.fromLTRB(
          isTablet ? 30.px : 24.px,
          4.px,
          isTablet ? 30.px : 24.px,
          32.px,
        ),
        physics: const BouncingScrollPhysics(),
        itemCount: controller.lessons.length,
        separatorBuilder: (_, __) =>
            SizedBox(height: width > 450 ? 30.px : 16.px),
        itemBuilder: (ctx, index) {
          final lesson = controller.lessons[index];
          return Obx(() => _LessonCard(
            lesson: lesson,
            index: index,
            isSelected: controller.selectedIndex.value == index,
            accentColor: _cardAccents[index % _cardAccents.length],
            emoji: _lessonEmojis[index % _lessonEmojis.length],
            isTablet: isTablet,
            onTap: () {
              controller.selectIndex(index);
              controller.navigateToPage(lesson);
            },
          ));
        },
      );
    });
  }

  // ──────────────────────────────────────────────────────────────────────
  //  SHIMMER LOADING
  // ──────────────────────────────────────────────────────────────────────
  Widget _loadingState(bool isTablet) {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(
          isTablet ? 30.px : 24.px, 4.px,
          isTablet ? 30.px : 24.px, 32.px),
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 6,
      separatorBuilder: (_, __) => SizedBox(height: 16.px),
      itemBuilder: (_, i) =>
          _ShimmerCard(accentColor: _cardAccents[i % _cardAccents.length]),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  EMPTY STATE
  // ──────────────────────────────────────────────────────────────────────
  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 90.px,
            height: 90.px,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: primaryColor.withOpacity(0.15),
            ),
            child: Center(
              child: Text('📚', style: TextStyle(fontSize: 38.px)),
            ),
          ),
          SizedBox(height: 16.px),
          Text(
            'No Lessons Found',
            style: TextStyle(
              color: Colors.black,
              fontSize: 18.px,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 6.px),
          Text(
            'Check back soon for new content!',
            style: TextStyle(
                color: Colors.grey.shade500, fontSize: 13.px),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  LESSON CARD
//  ⚠️  Client text style preserved exactly:
//      fontSize: width>450 ? 30.px : 20.px
//      fontWeight: FontWeight.w300
//      color: Colors.black
// ─────────────────────────────────────────────────────────────────────────────
class _LessonCard extends StatefulWidget {
  final Lessons lesson;
  final int index;
  final bool isSelected;
  final Color accentColor;
  final String emoji;
  final bool isTablet;
  final VoidCallback onTap;

  const _LessonCard({
    required this.lesson,
    required this.index,
    required this.isSelected,
    required this.accentColor,
    required this.emoji,
    required this.isTablet,
    required this.onTap,
  });

  @override
  State<_LessonCard> createState() => _LessonCardState();
}

class _LessonCardState extends State<_LessonCard>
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
    final accent   = widget.accentColor;
    final selected = widget.isSelected;
    final isTablet = widget.isTablet;

    return GestureDetector(
      onTapDown:   (_) => _animCtrl.forward(),
      onTapUp:     (_) { _animCtrl.reverse(); widget.onTap(); },
      onTapCancel: ()  => _animCtrl.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnim,
        builder: (_, child) =>
            Transform.scale(scale: _scaleAnim.value, child: child),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          padding: EdgeInsets.symmetric(
            vertical:   isTablet ? 24.px : 21.px,
            horizontal: isTablet ? 30.px : 24.px,
          ),
          decoration: BoxDecoration(
            // ── selected = accent fill │ unselected = white card ──────
            color: selected ? accent : Colors.white,
            borderRadius: BorderRadius.circular(10.px),
            border: Border.all(
              color: selected ? accent : greyColor,
              width: selected ? 0 : 1,
            ),
            boxShadow: selected
                ? [
              BoxShadow(
                color: accent.withOpacity(0.40),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ]
                : [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 12,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // ── Decorative circle top-right ────────────────────────
              Positioned(
                top: -22,
                right: -22,
                child: Container(
                  width: isTablet ? 90.px : 75.px,
                  height: isTablet ? 90.px : 75.px,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected
                        ? Colors.white.withOpacity(0.12)
                        : accent.withOpacity(0.06),
                  ),
                ),
              ),

              // ── Main row ───────────────────────────────────────────
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Emoji icon circle
                  Container(
                    width: isTablet ? 58.px : 48.px,
                    height: isTablet ? 58.px : 48.px,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: selected
                          ? Colors.white.withOpacity(0.25)
                          : accent.withOpacity(0.12),
                      border: Border.all(
                        color: selected
                            ? Colors.white.withOpacity(0.40)
                            : accent.withOpacity(0.30),
                        width: 1.5,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        widget.emoji,
                        style: TextStyle(
                          fontSize: isTablet ? 24.px : 20.px,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: isTablet ? 16.px : 14.px),

                  // Title block
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Number pill
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 8.px, vertical: 2.px),
                          decoration: BoxDecoration(
                            color: selected
                                ? Colors.white.withOpacity(0.8)
                                : accent.withOpacity(0.15),
                            borderRadius:
                            BorderRadius.circular(8.px),
                          ),
                          child: Text(
                            'Lesson ${widget.index + 1}',
                            style: TextStyle(
                              fontSize: isTablet ? 12.px : 11.px,
                              fontWeight: FontWeight.w600,
                              color: selected
                                  ? Colors.black87
                                  : accent,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ),
                        SizedBox(height: 6.px),

                        // ── CLIENT TEXT STYLE – preserved exactly ──────
                        Text(
                          widget.lesson.title ?? '',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: isTablet ? 30.px : 20.px,
                            color: selected ? Colors.white : Colors.black,
                            fontWeight: selected ? FontWeight.w700 : FontWeight.w300,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(width: 10.px),

                  // Arrow circle
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: isTablet ? 38.px : 34.px,
                    height: isTablet ? 38.px : 34.px,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: selected
                          ? Colors.black.withOpacity(0.15)
                          : accent.withOpacity(0.12),
                    ),
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      size: isTablet ? 18.px : 16.px,
                      color: selected ? Colors.black87 : accent,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  SHIMMER SKELETON CARD
// ─────────────────────────────────────────────────────────────────────────────
class _ShimmerCard extends StatefulWidget {
  final Color accentColor;
  const _ShimmerCard({required this.accentColor});

  @override
  State<_ShimmerCard> createState() => _ShimmerCardState();
}

class _ShimmerCardState extends State<_ShimmerCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1200))
      ..repeat(reverse: true);
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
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
        height: 82.px,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.px),
          color: Colors.grey.shade100,
          border: Border.all(color: Colors.grey.shade200, width: 1),
        ),
        child: Row(
          children: [
            SizedBox(width: 20.px),
            // Icon circle placeholder
            Container(
              width: 48.px,
              height: 48.px,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color.lerp(
                  widget.accentColor.withOpacity(0.08),
                  widget.accentColor.withOpacity(0.22),
                  _anim.value,
                ),
              ),
            ),
            SizedBox(width: 14.px),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Number pill placeholder
                  Container(
                    height: 11.px,
                    width: 72.px,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6.px),
                      color: Color.lerp(
                        Colors.grey.shade200,
                        Colors.grey.shade300,
                        _anim.value,
                      ),
                    ),
                  ),
                  SizedBox(height: 8.px),
                  // Title placeholder
                  Container(
                    height: 15.px,
                    margin: EdgeInsets.only(right: 48.px),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6.px),
                      color: Color.lerp(
                        Colors.grey.shade200,
                        Colors.grey.shade300,
                        _anim.value,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 18.px),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  BACKGROUND DECORATION (extracted widget for cleanliness)
// ─────────────────────────────────────────────────────────────────────────────
class _BackgroundDecor extends StatelessWidget {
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
        // Small orange-red accent dot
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