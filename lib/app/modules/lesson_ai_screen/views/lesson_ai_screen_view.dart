// ──────────────────────────────────────────────────────────────────────────────
//  lesson_ai_screen_view.dart
//  Place in: lib/app/modules/lesson_ai_screen/views/
// ──────────────────────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../data/apis/api_models/get_lesson_ai_model.dart';
import '../../../data/constants/icons_constant.dart';
import '../controllers/lesson_ai_screen_controller.dart';

// ── per-card accent colours cycling through the palette ─────────────────────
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

// ── lesson icon mapping (falls back to a default) ────────────────────────────
const _lessonIcons = [
  '📖', '✏️', '💬', '🔤', '🧠', '🎯', '📝', '💡',
];

class LessonAiScreenView extends GetView<LessonAiScreenController> {
  const LessonAiScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isTablet = w > 450;

    return Scaffold(
      backgroundColor: softWhiteNEw,
      body: Stack(
        children: [
          // ── Decorative background blobs ─────────────────────────────
          _backgroundDecor(),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _appBar(context, isTablet),
                _pageHeader(isTablet),
                Expanded(child: _lessonList(isTablet)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────
  //  BACKGROUND DECORATION
  // ──────────────────────────────────────────────────────────────────────
  Widget _backgroundDecor() {
    return Stack(
      children: [
        // Top-right blob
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
        // Bottom-left blob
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
        // Small accent dot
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

  // ──────────────────────────────────────────────────────────────────────
  //  APP BAR
  // ──────────────────────────────────────────────────────────────────────
  Widget _appBar(BuildContext context, bool isTablet) {
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: isTablet ? 30.px : 20.px, vertical: 10.px),
      child: Row(
        children: [
          // Back button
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
                context, isTablet ? 19 : 32),
            height: ResponsiveSize.heightPercentage(
                context, isTablet ? 4 : 5.5),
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
          isTablet ? 30.px : 24.px, 8.px, isTablet ? 30.px : 24.px, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Top badge ──────────────────────────────────────────────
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
                Text('✨', style: TextStyle(fontSize: 11.px)),
                SizedBox(width: 4.px),
                Text(
                  'AI-Powered Lessons',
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

          // ── Heading ────────────────────────────────────────────────
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'Choose Your\n',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: isTablet ? 32.px : 26.px,
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                  ),
                ),
                TextSpan(
                  text: 'Lesson',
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
            'Tap a topic below to start learning',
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
  Widget _lessonList(bool isTablet) {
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
            SizedBox(height: isTablet ? 20.px : 14.px),
        itemBuilder: (ctx, i) {
          return Obx(() => _LessonCard(
            lesson: controller.lessons[i],
            index: i,
            isSelected: controller.selectedIndex.value == i,
            accentColor:
            _cardAccents[i % _cardAccents.length],
            emoji: _lessonIcons[i % _lessonIcons.length],
            isTablet: isTablet,
            onTap: () {
              controller.selectIndex(i);
              controller.navigateToPage(
                  controller.lessons[i]);
            },
          ));
        },
      );
    });
  }

  // ──────────────────────────────────────────────────────────────────────
  //  LOADING STATE
  // ──────────────────────────────────────────────────────────────────────
  Widget _loadingState(bool isTablet) {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(
          isTablet ? 30.px : 24.px, 4.px, isTablet ? 30.px : 24.px, 32.px),
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 5,
      separatorBuilder: (_, __) => SizedBox(height: 14.px),
      itemBuilder: (_, i) => _ShimmerCard(
          accentColor: _cardAccents[i % _cardAccents.length]),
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
            'No Lessons Yet',
            style: TextStyle(
              color: Colors.black,
              fontSize: 18.px,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 6.px),
          Text(
            'Check back soon for new lessons!',
            style: TextStyle(
                color: Colors.grey.shade500, fontSize: 13.px),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  LESSON CARD WIDGET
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
  late AnimationController _animCtrl;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      lowerBound: 0.0,
      upperBound: 1.0,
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
    final accent = widget.accentColor;
    final selected = widget.isSelected;

    return GestureDetector(
      onTapDown: (_) => _animCtrl.forward(),
      onTapUp: (_) {
        _animCtrl.reverse();
        widget.onTap();
      },
      onTapCancel: () => _animCtrl.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnim,
        builder: (_, child) => Transform.scale(
          scale: _scaleAnim.value,
          child: child,
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            borderRadius:
            BorderRadius.circular(widget.isTablet ? 20.px : 18.px),
            color: selected ? accent : Colors.white,
            border: Border.all(
              color: selected ? accent : Colors.grey.shade200,
              width: selected ? 0 : 1.2,
            ),
            boxShadow: selected
                ? [
              BoxShadow(
                color: accent.withOpacity(0.40),
                blurRadius: 20,
                spreadRadius: 0,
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
            children: [
              // ── Decorative ring (top-right) ────────────────────────
              Positioned(
                top: -18,
                right: -18,
                child: Container(
                  width: 80.px,
                  height: 80.px,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected
                        ? Colors.white.withOpacity(0.12)
                        : accent.withOpacity(0.06),
                  ),
                ),
              ),

              // ── Main content ───────────────────────────────────────
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: widget.isTablet ? 24.px : 18.px,
                  vertical: widget.isTablet ? 22.px : 18.px,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // ── Emoji icon circle ──────────────────────────────
                    Container(
                      width: widget.isTablet ? 58.px : 50.px,
                      height: widget.isTablet ? 58.px : 50.px,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: selected
                            ? Colors.white.withOpacity(0.25)
                            : accent.withOpacity(0.12),
                        border: Border.all(
                          color: selected
                              ? Colors.white.withOpacity(0.4)
                              : accent.withOpacity(0.3),
                          width: 1.5,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          widget.emoji,
                          style: TextStyle(
                              fontSize:
                              widget.isTablet ? 24.px : 20.px),
                        ),
                      ),
                    ),

                    SizedBox(width: widget.isTablet ? 16.px : 14.px),

                    // ── Text block ────────────────────────────────────
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Number badge + title row
                          Row(
                            crossAxisAlignment:
                            CrossAxisAlignment.center,
                            children: [
                              // Lesson number pill
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 7.px,
                                    vertical: 2.px),
                                decoration: BoxDecoration(
                                  color: selected
                                      ? Colors.white.withOpacity(0.3)
                                      : accent.withOpacity(0.15),
                                  borderRadius:
                                  BorderRadius.circular(8.px),
                                ),
                                child: Text(
                                  '${widget.index + 1}',
                                  style: TextStyle(
                                    fontSize:
                                    widget.isTablet ? 12.px : 11.px,
                                    fontWeight: FontWeight.w800,
                                    color: selected
                                        ? Colors.white
                                        : accent.withOpacity(0.85),
                                  ),
                                ),
                              ),
                              SizedBox(width: 8.px),
                              Expanded(
                                child: Text(
                                  widget.lesson.lessonName ?? '',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: widget.isTablet
                                        ? 20.px
                                        : 17.px,
                                    color: selected
                                        ? Colors.white
                                        : Colors.black,
                                    fontWeight: selected ? FontWeight.w600 : FontWeight.w700,
                                    letterSpacing: -0.2,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          // Description
                          if ((widget.lesson.lessonDescription ?? '')
                              .isNotEmpty) ...[
                            SizedBox(height: 5.px),
                            Text(
                              widget.lesson.lessonDescription ?? '',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize:
                                widget.isTablet ? 14.px : 13.px,
                                color: selected
                                    ? Colors.white
                                    : Colors.black,
                                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                    SizedBox(width: 8.px),

                    // ── Arrow icon ─────────────────────────────────────
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: widget.isTablet ? 36.px : 32.px,
                      height: widget.isTablet ? 36.px : 32.px,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: selected
                            ? Colors.white70.withOpacity(0.15)
                            : accent.withOpacity(0.12),
                      ),
                      child: Icon(
                        Icons.arrow_forward_rounded,
                        size: widget.isTablet ? 18.px : 16.px,
                        color: selected ? Colors.white : accent,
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
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200))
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
        height: 80.px,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18.px),
          color: Colors.grey.shade100,
          border: Border.all(color: Colors.grey.shade200, width: 1),
        ),
        child: Row(
          children: [
            SizedBox(width: 18.px),
            // Icon placeholder
            Container(
              width: 50.px,
              height: 50.px,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color.lerp(
                  widget.accentColor.withOpacity(0.08),
                  widget.accentColor.withOpacity(0.20),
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
                  Container(
                    height: 14.px,
                    width: double.infinity,
                    margin: EdgeInsets.only(right: 60.px),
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
                  Container(
                    height: 10.px,
                    width: double.infinity,
                    margin: EdgeInsets.only(right: 120.px),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6.px),
                      color: Color.lerp(
                        Colors.grey.shade100,
                        Colors.grey.shade200,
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