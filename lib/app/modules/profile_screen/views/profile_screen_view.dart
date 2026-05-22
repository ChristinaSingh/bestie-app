// ──────────────────────────────────────────────────────────────────────────────
//  profile_screen_view.dart
//  Place in: lib/app/modules/profile_screen/views/
//  Background blobs identical to LessonAiScreenView.
//  All original font sizes & fontWeights are preserved exactly.
// ──────────────────────────────────────────────────────────────────────────────

import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/data/constants/icons_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/profile_screen_controller.dart';

// ── Menu items config ─────────────────────────────────────────────────────────
const _menuEmojis = ['👤', '🔒', '❓', '📄', '🚪', '🗑️'];
const _menuAccents = [
  Color(0xff7FFFD4), // aquamarine
  Color(0xff00E7F2), // cyan
  Color(0xffF77A05), // amber
  Color(0xff0b777a), // teal
  Color(0xffF94F02), // orange-red
  Color(0xffD44638), // deep red
];

class ProfileScreenView extends GetView<ProfileScreenController> {
  const ProfileScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isTablet = width > 450;

    // Build tappable items list
    final List<_MenuItem> items = [
      _MenuItem(StringConstants.profile, IconConstants.icUserProfile,
          controller.goToProfile),
      _MenuItem(StringConstants.changePassword, IconConstants.icChangePassword,
          controller.goToChangePassword),
      _MenuItem(StringConstants.helpCenter, IconConstants.icHelp,
          controller.goToHelpCenter),
      _MenuItem(StringConstants.privacyPolicy, IconConstants.icPrivacyPolicy,
          controller.goToPrivacyPolicy),
      _MenuItem(
          StringConstants.logOut, IconConstants.icLogOut, controller.logout,
          isDanger: true),
      _MenuItem(StringConstants.deleteAccount, IconConstants.icLogOut,
          controller.openDeleteAccountDialog,
          isDanger: true),
    ];

    return Scaffold(
      backgroundColor: softWhiteNEw,
      body: Stack(
        children: [
          // ── Background blobs (identical to LessonAiScreenView) ──────
          const _BackgroundDecor(),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── App bar ──────────────────────────────────────────
                _appBar(context, isTablet),

                // ── Scrollable body ───────────────────────────────────
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(
                      horizontal: isTablet ? 30.px : 25.px,
                      vertical: isTablet ? 30.px : 25.px,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: isTablet ? 35.px : 30.px),

                        // ── "Profile" heading ──────────────────────
                        // CLIENT FONT: 28.px / w200 — preserved
                        Text(
                          StringConstants.profile,
                          style: TextStyle(
                            fontSize: isTablet ? 28.px : 28.px,
                            color: Colors.black,
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                        SizedBox(height: 20.px),

                        // ── Menu tiles ─────────────────────────────
                        ...List.generate(items.length, (i) {
                          return _ProfileTile(
                            item: items[i],
                            emoji: _menuEmojis[i],
                            accent: _menuAccents[i],
                            width: width,
                          );
                        }),
                      ],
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

  // ── App bar ────────────────────────────────────────────────────────────
  Widget _appBar(BuildContext context, bool isTablet) {
    return SizedBox(
      height: isTablet ? 90 : 75,
      child: Center(
        child: CommonWidgets.appIcons(
          assetName: IconConstants.icLogoBlackHorizontal,
          width: ResponsiveSize.widthPercentage(context, 32),
          height: ResponsiveSize.heightPercentage(context, 6),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  DATA CLASS
// ─────────────────────────────────────────────────────────────────────────────
class _MenuItem {
  final String label;
  final String icon;
  final VoidCallback onTap;
  final bool isDanger;
  const _MenuItem(this.label, this.icon, this.onTap, {this.isDanger = false});
}

// ─────────────────────────────────────────────────────────────────────────────
//  PROFILE TILE
//  ⚠️  Label: fontSize width>450?25:20  /  w>450?w400:w200  — preserved
// ─────────────────────────────────────────────────────────────────────────────
class _ProfileTile extends StatefulWidget {
  final _MenuItem item;
  final String emoji;
  final Color accent;
  final double width;

  const _ProfileTile({
    required this.item,
    required this.emoji,
    required this.accent,
    required this.width,
  });

  @override
  State<_ProfileTile> createState() => _ProfileTileState();
}

class _ProfileTileState extends State<_ProfileTile>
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
    final isTablet = widget.width > 450;
    final isDanger = widget.item.isDanger;

    return GestureDetector(
      onTapDown: (_) => _animCtrl.forward(),
      onTapUp: (_) {
        _animCtrl.reverse();
        widget.item.onTap();
      },
      onTapCancel: () => _animCtrl.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnim,
        builder: (_, child) =>
            Transform.scale(scale: _scaleAnim.value, child: child),
        child: Container(
          margin: EdgeInsets.only(bottom: isTablet ? 18.px : 14.px),
          padding: EdgeInsets.symmetric(
            vertical: isTablet ? 18.px : 14.px,
            horizontal: isTablet ? 20.px : 18.px,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18.px),
            border: Border.all(
              color: Colors.grey.shade200,
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // ── Decorative ghost circle top-right ──────────────────
              Positioned(
                top: -18,
                right: -18,
                child: Container(
                  width: isTablet ? 70.px : 60.px,
                  height: isTablet ? 70.px : 60.px,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: accent.withOpacity(0.07),
                  ),
                ),
              ),

              Row(
                children: [
                  // ── Emoji icon circle ───────────────────────────────
                  Container(
                    width: isTablet ? 52.px : 44.px,
                    height: isTablet ? 52.px : 44.px,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: accent.withOpacity(0.15),
                      border: Border.all(
                        color: accent.withOpacity(0.35),
                        width: 1.5,
                      ),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Text(
                          widget.emoji,
                          style: TextStyle(fontSize: isTablet ? 20.px : 18.px),
                        ),
                        // Overlay SVG icon subtly on top of emoji
                        Opacity(
                          opacity:
                              0.0, // hides svg; change to ~0.5 if you prefer SVG
                          child: SvgPicture.asset(
                            widget.item.icon,
                            colorFilter:
                                ColorFilter.mode(accent, BlendMode.srcIn),
                            width: isTablet ? 22.px : 18.px,
                            height: isTablet ? 22.px : 18.px,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(width: isTablet ? 16.px : 14.px),

                  // ── Label — CLIENT FONT SIZE & WEIGHT preserved ─────
                  Expanded(
                    child: Text(
                      widget.item.label,
                      style: TextStyle(
                        color: isDanger ? secondaryColor : Colors.black,
                        fontSize: isTablet ? 25 : 20,
                        fontWeight:
                            isTablet ? FontWeight.w400 : FontWeight.w200,
                      ),
                    ),
                  ),

                  // ── Arrow ────────────────────────────────────────────
                  Container(
                    width: isTablet ? 34.px : 30.px,
                    height: isTablet ? 34.px : 30.px,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: accent.withOpacity(0.12),
                    ),
                    child: Icon(
                      isDanger
                          ? Icons.logout_rounded
                          : Icons.arrow_forward_ios_rounded,
                      color: isDanger ? secondaryColor : Colors.black87,
                      size: isTablet ? 15.px : 13.px,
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
//  BACKGROUND DECORATION  ← identical to LessonAiScreenView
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
          top: 160,
          left: 50,
          child: Container(
            width: 100,
            height: 100,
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
