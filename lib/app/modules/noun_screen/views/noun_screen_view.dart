import 'package:bestie/app/common/colors.dart';
import 'package:bestie/app/common/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:video_player/video_player.dart';

import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../data/constants/icons_constant.dart';
import '../controllers/noun_screen_controller.dart';

class NounScreenView extends GetView<NounScreenController> {
  const NounScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isTablet = width > 450;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: _buildAppBar(context, isTablet),
      body: Obx(() {
        controller.count.value;
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isTablet ? 32.px : 20.px),
            child: SingleChildScrollView(
              controller: controller.scrollController,
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  SizedBox(height: 16.px),

                  // Tutor Avatar Section
                  _buildTutorSection(isTablet),

                  SizedBox(height: 16.px),

                  // Playback Controls
                  _buildPlaybackControls(isTablet),

                  SizedBox(height: 8.px),

                  // Audio Progress
                  _buildAudioProgress(),

                  SizedBox(height: 20.px),

                  // Chat Section
                  _buildChatSection(context, isTablet),

                  SizedBox(height: 16.px),

                  // Tip Card (Formula/Hint)
                  _buildTipCard(isTablet),

                  SizedBox(height: 16.px),

                  // Next Button
                  _buildNextButton(isTablet),

                  SizedBox(height: 24.px),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, bool isTablet) {
    return AppBar(
      automaticallyImplyLeading: false,
      elevation: 0,
      backgroundColor: const Color(0xFFFAFAFA),
      surfaceTintColor: const Color(0xFFFAFAFA),
      toolbarHeight: isTablet ? 80 : 60,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              padding: EdgeInsets.all(isTablet ? 12.px : 8.px),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(
                Icons.arrow_back_ios_new,
                size: isTablet ? 24 : 20,
                color: Colors.grey[700],
              ),
            ),
          ),
          // Logo
          CommonWidgets.appIcons(
            assetName: IconConstants.icLogoBlackHorizontal,
            width: ResponsiveSize.widthPercentage(context, isTablet ? 25 : 30),
            height: ResponsiveSize.heightPercentage(context, isTablet ? 5 : 5),
          ),
          SizedBox(width: isTablet ? 48 : 36),
        ],
      ),
    );
  }

  Widget _buildTutorSection(bool isTablet) {
    return Obx(() {
      if (!controller.isInitialized.value) {
        return SizedBox(
          height: isTablet ? 200 : 160,
          child: const Center(
            child: CircularProgressIndicator(color: Colors.green),
          ),
        );
      }

      return Column(
        children: [
          // Tutor Name/Title
          Text(
            "Your English Tutor 👋",
            style: TextStyle(
              fontFamily: 'poppinsLight',
              fontSize: isTablet ? 20 : 16,
              fontWeight: FontWeight.w300,
              color: Colors.grey[700],
            ),
          ),
          SizedBox(height: 12.px),

          // Video Avatar
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                height: isTablet ? 180 : 140,
                width: isTablet ? 180 : 140,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.withOpacity(0.2),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Container(color: Colors.white),
                      ),
                      FittedBox(
                        fit: BoxFit.cover,
                        child: SizedBox(
                          width: controller.videoPlayerController.value.size.width,
                          height: controller.videoPlayerController.value.size.height,
                          child: VideoPlayer(controller.videoPlayerController),
                        ),
                      ),
                      // Gradient overlay at bottom
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        height: 30,
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Colors.white],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Audio State Badge
              Positioned(
                bottom: 0,
                child: _buildAudioStateBadge(),
              ),
            ],
          ),
        ],
      );
    });
  }

  Widget _buildAudioStateBadge() {
    return Obx(() {
      String text;
      Color color;
      IconData icon;

      switch (controller.audioState.value) {
        case AudioState.loading:
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.blue[100],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.blue[700],
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  "Loading...",
                  style: TextStyle(
                    fontFamily: 'poppinsLight',
                    fontSize: 12,
                    color: Colors.blue[700],
                  ),
                ),
              ],
            ),
          );
        case AudioState.playing:
          text = "Speaking...";
          color = Colors.green;
          icon = Icons.volume_up;
          break;
        case AudioState.paused:
          text = "Paused";
          color = Colors.orange;
          icon = Icons.pause;
          break;
        default:
          return const SizedBox.shrink();
      }

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 6),
            Text(
              text,
              style: TextStyle(
                fontFamily: 'poppinsLight',
                fontSize: 12,
                color: color,
                fontWeight: FontWeight.w300,
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildPlaybackControls(bool isTablet) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Stop Button
        _buildControlButton(
          icon: Icons.stop_rounded,
          onTap: () => controller.stopPlayback(),
          isTablet: isTablet,
        ),
        SizedBox(width: isTablet ? 24 : 16),

        // Play/Pause Button (larger)
        Obx(() {
          final isPlaying = controller.audioState.value == AudioState.playing;
          return GestureDetector(
            onTap: () => controller.togglePlayPause(),
            child: Container(
              padding: EdgeInsets.all(isTablet ? 16 : 12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green[400]!, Colors.green[600]!],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.withOpacity(0.3),
                    blurRadius: 12,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Icon(
                isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                color: Colors.white,
                size: isTablet ? 32 : 28,
              ),
            ),
          );
        }),
        SizedBox(width: isTablet ? 24 : 16),

        // Replay Button
        _buildControlButton(
          icon: Icons.replay_rounded,
          onTap: () => controller.replayAudio(),
          isTablet: isTablet,
        ),
      ],
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onTap,
    required bool isTablet,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(isTablet ? 12 : 10),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: Colors.grey[700],
          size: isTablet ? 24 : 20,
        ),
      ),
    );
  }

  Widget _buildAudioProgress() {
    return Obx(() {
      final duration = controller.audioDuration.value;
      final position = controller.audioPosition.value;

      if (duration.inMilliseconds == 0) {
        return const SizedBox(height: 20);
      }

      final progress = position.inMilliseconds / duration.inMilliseconds;

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                backgroundColor: Colors.grey[200],
                valueColor: AlwaysStoppedAnimation<Color>(Colors.green[500]!),
                minHeight: 4,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _formatDuration(position),
                  style: TextStyle(
                    fontFamily: 'poppinsLight',
                    fontSize: 10,
                    color: Colors.grey[500],
                  ),
                ),
                Text(
                  _formatDuration(duration),
                  style: TextStyle(
                    fontFamily: 'poppinsLight',
                    fontSize: 10,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  Widget _buildChatSection(BuildContext context, bool isTablet) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.35,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          // Messages List
          Expanded(
            child: Obx(() => controller.messages.isNotEmpty
                ? AnimatedList(
              key: controller.listKey,
              padding: EdgeInsets.all(isTablet ? 20 : 16),
              initialItemCount: controller.messages.length,
              physics: const BouncingScrollPhysics(),
              controller: controller.scrollControllerList,
              itemBuilder: (context, index, animation) {
                final msg = controller.messages[index];
                return SizeTransition(
                  sizeFactor: animation,
                  child: _buildMessageBubble(msg, isTablet),
                );
              },
            )
                : controller.showLoading.value
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Colors.green[500]),
                  const SizedBox(height: 12),
                  Text(
                    "Loading your lesson... 📚",
                    style: TextStyle(
                      fontFamily: 'poppinsLight',
                      fontSize: 16,
                      fontWeight: FontWeight.w300,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            )
                : Center(
              child: Text(
                "Let's start learning! 🌟",
                style: TextStyle(
                  fontFamily: 'poppinsLight',
                  fontSize: 18,
                  fontWeight: FontWeight.w300,
                  color: Colors.grey[500],
                ),
              ),
            )),
          ),

          // Input Section
          _buildInputSection(isTablet),
        ],
      ),
    );
  }

  Widget _buildInputSection(bool isTablet) {
    return Obx(() {
      final isEnabled = controller.isInputEnabled;
      final isLoading = controller.isSending.value;

      return Container(
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isEnabled ? Colors.grey[50] : Colors.grey[100],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isEnabled ? Colors.green[200]! : Colors.grey[300]!,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            // Text Field
            Expanded(
              child: TextField(
                controller: controller.answerController,
                focusNode: controller.focusNodeAnswer,
                enabled: isEnabled && !isLoading,
                style: TextStyle(
                  fontFamily: 'poppinsLight',
                  color: Colors.grey[800],
                  fontSize: isTablet ? 17 : 15,
                  fontWeight: FontWeight.w300,
                ),
                decoration: InputDecoration(
                  hintText: isEnabled
                      ? "Type or speak your answer... ✍️"
                      : "Tap 'Next' to continue! 🚀",
                  hintStyle: TextStyle(
                    fontFamily: 'poppinsLight',
                    color: Colors.grey[400],
                    fontSize: isTablet ? 16 : 14,
                    fontWeight: FontWeight.w300,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: isTablet ? 14 : 12,
                  ),
                ),
                onSubmitted: isEnabled ? (_) => controller.submitTypedAnswer() : null,
              ),
            ),

            // Mic Button
            GestureDetector(
              onTap: isEnabled && !isLoading ? () => controller.startListening() : null,
              child: Container(
                padding: EdgeInsets.all(isTablet ? 10 : 8),
                margin: const EdgeInsets.only(right: 4),
                decoration: BoxDecoration(
                  color: isEnabled
                      ? (controller.isListening.value ? Colors.red[400] : Colors.green[100])
                      : Colors.grey[200],
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.mic,
                  color: isEnabled
                      ? (controller.isListening.value ? Colors.white : Colors.green[700])
                      : Colors.grey[400],
                  size: isTablet ? 22 : 20,
                ),
              ),
            ),

            // Send Button
            GestureDetector(
              onTap: isEnabled && !isLoading ? () => controller.submitTypedAnswer() : null,
              child: Container(
                padding: EdgeInsets.all(isTablet ? 10 : 8),
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  gradient: isEnabled
                      ? LinearGradient(
                    colors: [Colors.green[400]!, Colors.green[600]!],
                  )
                      : null,
                  color: isEnabled ? null : Colors.grey[300],
                  shape: BoxShape.circle,
                ),
                child: isLoading
                    ? SizedBox(
                  width: isTablet ? 22 : 20,
                  height: isTablet ? 22 : 20,
                  child: const CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
                    : Icon(
                  Icons.send_rounded,
                  color: isEnabled ? Colors.white : Colors.grey[500],
                  size: isTablet ? 22 : 20,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildMessageBubble(ChatMessage msg, bool isTablet) {
    return GestureDetector(
      onTap: () {
        if (msg.audioUrl?.isNotEmpty == true) {
          controller.playAudioWithVideoSync(msg.audioUrl!);
        }
      },
      child: Align(
        alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          margin: EdgeInsets.symmetric(vertical: isTablet ? 10 : 8),
          padding: EdgeInsets.symmetric(
            horizontal: isTablet ? 18 : 14,
            vertical: isTablet ? 14 : 12,
          ),
          constraints: BoxConstraints(maxWidth: isTablet ? 450 : 260),
          decoration: BoxDecoration(
            gradient: _getMessageGradient(msg),
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(18),
              topRight: const Radius.circular(18),
              bottomLeft: Radius.circular(msg.isUser ? 18 : 4),
              bottomRight: Radius.circular(msg.isUser ? 4 : 18),
            ),
            boxShadow: [
              BoxShadow(
                color: _getMessageShadowColor(msg),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── MAIN LESSON TEXT ── bigger + thin poppinsLight font
              Text(
                msg.text,
                style: TextStyle(
                  fontFamily: 'poppinsLight',
                  fontSize: isTablet ? 18 : 16,      // ← bigger
                  fontWeight: FontWeight.w300,        // ← thin
                  color: msg.isUser ? Colors.white : _getTextColor(msg),
                  height: 1.5,
                ),
              ),

              // Audio replay hint
              if (!msg.isUser && msg.audioUrl?.isNotEmpty == true) ...[
                const SizedBox(height: 8),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.volume_up_rounded,
                      size: 12,
                      color: _getHintColor(msg),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "Tap to hear again",
                      style: TextStyle(
                        fontFamily: 'poppinsLight',
                        fontSize: 11,
                        color: _getHintColor(msg),
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  LinearGradient _getMessageGradient(ChatMessage msg) {
    if (msg.isUser) {
      return LinearGradient(
        colors: [Colors.blue[400]!, Colors.blue[600]!],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    }

    switch (msg.messageType) {
      case MessageType.correct:
        return LinearGradient(
          colors: [Colors.green[50]!, Colors.green[100]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case MessageType.encouragement:
      case MessageType.hint:
        return LinearGradient(
          colors: [Colors.orange[50]!, Colors.orange[100]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case MessageType.showAnswer:
        return LinearGradient(
          colors: [Colors.purple[50]!, Colors.purple[100]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case MessageType.lessonComplete:
        return LinearGradient(
          colors: [Colors.amber[50]!, Colors.amber[100]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      default:
        return LinearGradient(
          colors: [Colors.grey[100]!, Colors.grey[200]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
    }
  }

  Color _getMessageShadowColor(ChatMessage msg) {
    if (msg.isUser) return Colors.blue.withOpacity(0.2);

    switch (msg.messageType) {
      case MessageType.correct:
        return Colors.green.withOpacity(0.15);
      case MessageType.encouragement:
      case MessageType.hint:
        return Colors.orange.withOpacity(0.15);
      case MessageType.showAnswer:
        return Colors.purple.withOpacity(0.15);
      case MessageType.lessonComplete:
        return Colors.amber.withOpacity(0.15);
      default:
        return Colors.grey.withOpacity(0.1);
    }
  }

  Color _getTextColor(ChatMessage msg) {
    switch (msg.messageType) {
      case MessageType.correct:
        return Colors.green[800]!;
      case MessageType.encouragement:
      case MessageType.hint:
        return Colors.orange[800]!;
      case MessageType.showAnswer:
        return Colors.purple[800]!;
      case MessageType.lessonComplete:
        return Colors.amber[900]!;
      default:
        return Colors.grey[800]!;
    }
  }

  Color _getHintColor(ChatMessage msg) {
    switch (msg.messageType) {
      case MessageType.correct:
        return Colors.green[400]!;
      case MessageType.encouragement:
      case MessageType.hint:
        return Colors.orange[400]!;
      case MessageType.showAnswer:
        return Colors.purple[400]!;
      case MessageType.lessonComplete:
        return Colors.amber[600]!;
      default:
        return Colors.grey[400]!;
    }
  }

  Widget _buildTipCard(bool isTablet) {
    return Obx(() {
      if (controller.formula.value.isEmpty && controller.hint.value.isEmpty) {
        return const SizedBox.shrink();
      }

      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(isTablet ? 20 : 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue[50]!, Colors.indigo[50]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.blue[100]!),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blue[100],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.lightbulb_outline,
                    color: Colors.blue[700],
                    size: isTablet ? 22 : 18,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  "Learning Tip 💡",
                  style: TextStyle(
                    fontFamily: 'poppinsLight',
                    fontSize: isTablet ? 18 : 16,     // ← bigger
                    fontWeight: FontWeight.w300,       // ← thin
                    color: Colors.blue[800],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Formula
            if (controller.formula.value.isNotEmpty) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Text(
                      "📐 ",
                      style: TextStyle(fontSize: isTablet ? 18 : 16),
                    ),
                    Expanded(
                      child: Text(
                        controller.formula.value,
                        style: TextStyle(
                          fontFamily: 'poppinsLight',
                          fontSize: isTablet ? 17 : 15,    // ← bigger
                          fontWeight: FontWeight.w300,      // ← thin
                          color: Colors.grey[800],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            // Hint
            if (controller.hint.value.isNotEmpty) ...[
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "🎯 ",
                    style: TextStyle(fontSize: isTablet ? 18 : 16),
                  ),
                  Expanded(
                    child: Text(
                      controller.hint.value,
                      style: TextStyle(
                        fontFamily: 'poppinsLight',
                        fontSize: isTablet ? 16 : 14,    // ← bigger
                        fontWeight: FontWeight.w300,      // ← thin
                        color: Colors.grey[700],
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      );
    });
  }

  Widget _buildNextButton(bool isTablet) {
    return Obx(() {
      final showNext = controller.shouldMoveNext.value || controller.isLessonComplete.value;

      return AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: double.infinity,
        child: GestureDetector(
          onTap: () => controller.goToNextQuestion(),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 24,
              vertical: isTablet ? 16 : 14,
            ),
            decoration: BoxDecoration(
              gradient: showNext
                  ? LinearGradient(
                colors: [Colors.green[400]!, Colors.green[600]!],
              )
                  : null,
              color: showNext ? null : Colors.grey[200],
              borderRadius: BorderRadius.circular(16),
              boxShadow: showNext
                  ? [
                BoxShadow(
                  color: Colors.green.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
                  : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  showNext ? "Continue Learning! 🚀" : "Next Question",
                  style: TextStyle(
                    fontFamily: 'poppinsLight',
                    fontSize: isTablet ? 20 : 17,     // ← bigger
                    fontWeight: FontWeight.w300,       // ← thin
                    color: showNext ? Colors.white : Colors.grey[500],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.arrow_forward_rounded,
                  color: showNext ? Colors.white : Colors.grey[500],
                  size: isTablet ? 24 : 20,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

// import 'package:bestie/app/common/colors.dart';
// import 'package:bestie/app/common/text_styles.dart';
// import 'package:bestie/app/data/constants/string_constants.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:responsive_sizer/responsive_sizer.dart';
// import 'package:video_player/video_player.dart';
//
// import '../../../common/common_widgets.dart';
// import '../../../common/responsive_size.dart';
// import '../../../data/constants/icons_constant.dart';
// import '../controllers/noun_screen_controller.dart';
//
// class NounScreenView extends GetView<NounScreenController> {
//   const NounScreenView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     void insertMessage(ChatMessage msg) {
//       controller.messages.add(msg);
//       controller.listKey.currentState
//           ?.insertItem(controller.messages.length - 1);
//     }
//
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//     final isTablet = width > 450;
//
//     return Scaffold(
//       backgroundColor: softWhiteNEw,
//       appBar: _buildAppBar(context, width, isTablet),
//       body: Obx(() {
//         controller.count.value;
//         return SafeArea(
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 24.px),
//             child: SingleChildScrollView(
//               controller: controller.scrollController,
//               physics: const BouncingScrollPhysics(),
//               child: Column(
//                 children: [
//                   // SizedBox(height: 10.px),
//                   //
//                   // // Progress Indicator
//                   // _buildProgressIndicator(isTablet),
//
//                   SizedBox(height: 10.px),
//
//                   // Video Player Section
//                   _buildVideoSection(width, isTablet),
//
//                   SizedBox(height: 10.px),
//
//                   // Video Controls
//                   _buildVideoControls(width, isTablet),
//
//                   SizedBox(height: 20.px),
//
//                   // Attempt Info
//                   _buildAttemptInfo(width, isTablet),
//
//                   SizedBox(height: 20.px),
//
//                   // Chat Container
//                   _buildChatContainer(context, width, isTablet, insertMessage),
//
//                   SizedBox(height: 20.px),
//
//                   // Formula Container
//                   _buildFormulaContainer(width, isTablet),
//
//                   SizedBox(height: 20.px),
//
//                   // Next Button
//                   _buildNextButton(width, isTablet),
//
//                   SizedBox(height: 20.px),
//                 ],
//               ),
//             ),
//           ),
//         );
//       }),
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════
//   // APP BAR
//   // ═══════════════════════════════════════════════════════════
//   PreferredSizeWidget _buildAppBar(
//       BuildContext context, double width, bool isTablet) {
//     return width > 450
//         ? PreferredSize(
//             preferredSize: Size.fromHeight(90),
//             child: AppBar(
//               automaticallyImplyLeading: false,
//               elevation: 0,
//               backgroundColor: softWhiteNEw,
//               surfaceTintColor: softWhiteNEw,
//               title: Row(
//                 children: [
//                   GestureDetector(
//                     onTap: () => Get.back(),
//                     child: CommonWidgets.appIconsSvg(
//                       assetName: IconConstants.icBack,
//                       width: 42.px,
//                       height: 42.px,
//                     ),
//                   ),
//                   const Spacer(),
//                   CommonWidgets.appIcons(
//                     assetName: IconConstants.icLogoBlackHorizontal,
//                     width: ResponsiveSize.widthPercentage(context, 28),
//                     height: ResponsiveSize.heightPercentage(context, 6),
//                   ),
//                   const Spacer(),
//                 ],
//               ),
//             ),
//           )
//         : AppBar(
//             automaticallyImplyLeading: false,
//             elevation: 0,
//             backgroundColor: softWhiteNEw,
//             surfaceTintColor: softWhiteNEw,
//             title: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 GestureDetector(
//                   onTap: () => Get.back(),
//                   child: CommonWidgets.appIconsSvg(
//                     assetName: IconConstants.icBack,
//                     width: 32.px,
//                     height: 32.px,
//                   ),
//                 ),
//                 CommonWidgets.appIcons(
//                   assetName: IconConstants.icLogoBlackHorizontal,
//                   width: ResponsiveSize.widthPercentage(context, 30),
//                   height: ResponsiveSize.heightPercentage(context, 5),
//                 ),
//                 SizedBox(width: 40),
//               ],
//             ),
//           );
//   }
//
//   // ═══════════════════════════════════════════════════════════
//   // PROGRESS INDICATOR
//   // ═══════════════════════════════════════════════════════════
//   Widget _buildProgressIndicator(bool isTablet) {
//     return Obx(() => Column(
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   "Question ${controller.currentQuestionNumber.value + 1} of ${controller.totalQuestions.value}",
//                   style: TextStyle(
//                     fontSize: isTablet ? 16 : 12,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 Text(
//                   "${controller.progressPercentage.value.toStringAsFixed(1)}%",
//                   style: TextStyle(
//                     fontSize: isTablet ? 16 : 12,
//                     fontWeight: FontWeight.bold,
//                     color: primaryColor,
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 8),
//             ClipRRect(
//               borderRadius: BorderRadius.circular(10),
//               child: LinearProgressIndicator(
//                 value: controller.progressPercentage.value / 100,
//                 minHeight: isTablet ? 10 : 6,
//                 backgroundColor: Colors.grey[300],
//                 valueColor: AlwaysStoppedAnimation<Color>(
//                   controller.isCorrectAnswer.value
//                       ? Colors.green
//                       : primaryColor,
//                 ),
//               ),
//             ),
//           ],
//         ));
//   }
//
//   // ═══════════════════════════════════════════════════════════
//   // VIDEO SECTION
//   // ═══════════════════════════════════════════════════════════
//   Widget _buildVideoSection(double width, bool isTablet) {
//     return Row(
//       children: [
//         const Spacer(),
//         SizedBox(width: isTablet ? 80.px : 40.px),
//         Center(
//           child: Obx(() {
//             if (!controller.isInitialized.value) {
//               return const CircularProgressIndicator();
//             }
//             return Stack(
//               alignment: Alignment.center,
//               children: [
//                 Container(
//                   height: isTablet ? 200 : 150,
//                   width: isTablet ? 200 : 150,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(16.px),
//                   ),
//                   clipBehavior: Clip.none,
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(16.px),
//                     child: Stack(
//                       alignment: Alignment.center,
//                       children: [
//                         Positioned.fill(
//                           child: Container(color: Colors.white),
//                         ),
//                         FittedBox(
//                           fit: BoxFit.contain,
//                           child: SizedBox(
//                             width: controller
//                                 .videoPlayerController.value.size.width,
//                             height: controller
//                                 .videoPlayerController.value.size.height,
//                             child:
//                                 VideoPlayer(controller.videoPlayerController),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 Positioned(
//                   bottom: 0,
//                   left: 0,
//                   right: 0,
//                   height: isTablet ? 60 : 15,
//                   child: Container(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         begin: Alignment.topCenter,
//                         end: Alignment.bottomCenter,
//                         colors: [
//                           isTablet ? Colors.white : Colors.transparent,
//                           Colors.white,
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             );
//           }),
//         ),
//         const Spacer(),
//         SizedBox(width: 50),
//       ],
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════
//   // VIDEO CONTROLS
//   // ═══════════════════════════════════════════════════════════
//   Widget _buildVideoControls(double width, bool isTablet) {
//     final iconSize = isTablet ? 70.px : 40.px;
//
//     return Row(
//       mainAxisAlignment: isTablet
//           ? MainAxisAlignment.spaceBetween
//           : MainAxisAlignment.spaceEvenly,
//       children: [
//         if (isTablet) SizedBox(width: 50),
//         GestureDetector(
//           onTap: () => controller.stopVideo(),
//           child: CommonWidgets.appIcons(
//             assetName: IconConstants.icStop,
//             width: iconSize,
//             height: iconSize,
//             color: secondaryColorOld,
//           ),
//         ),
//         GestureDetector(
//           onTap: () => controller.playPause(),
//           child: Obx(() {
//             controller.count.value;
//             return CommonWidgets.appIcons(
//               assetName: controller.isVideoPlaying.value
//                   ? IconConstants.icPlay
//                   : IconConstants.icPause,
//               width: iconSize,
//               height: iconSize,
//               color: secondaryColorOld,
//             );
//           }),
//         ),
//         GestureDetector(
//           onTap: () => controller.forwardVideo(),
//           child: CommonWidgets.appIcons(
//             assetName: IconConstants.icSpeedNext,
//             width: iconSize,
//             height: iconSize,
//             color: secondaryColorOld,
//           ),
//         ),
//         GestureDetector(
//           onTap: () => controller.backwardVideo(),
//           child: CommonWidgets.appIcons(
//             assetName: IconConstants.icSpeedBack,
//             width: iconSize,
//             height: iconSize,
//             color: secondaryColorOld,
//           ),
//         ),
//         if (isTablet) SizedBox(width: 50),
//       ],
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════
//   // ATTEMPT INFO - UPDATED WITH FULL ATTEMPT MANAGEMENT
//   // ═══════════════════════════════════════════════════════════
//   Widget _buildAttemptInfo(double width, bool isTablet) {
//     return Obx(() {
//       final attemptColor = controller.getAttemptColor();
//       final isCorrect = controller.isCorrectAnswer.value;
//       final canRetry = controller.canRetry.value;
//
//       return Container(
//         padding: EdgeInsets.symmetric(
//           horizontal: isTablet ? 20 : 12,
//           vertical: isTablet ? 12 : 8,
//         ),
//         decoration: BoxDecoration(
//           color: isCorrect
//               ? Colors.green.withOpacity(0.1)
//               : attemptColor.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(isTablet ? 20 : 12),
//           border: Border.all(
//             width: isTablet ? 2 : 1,
//             color: isCorrect ? Colors.green : attemptColor,
//           ),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             // Current Attempt
//             Row(
//               children: [
//                 Icon(
//                   isCorrect
//                       ? Icons.check_circle
//                       : (canRetry ? Icons.refresh : Icons.error),
//                   color: isCorrect ? Colors.green : attemptColor,
//                   size: isTablet ? 24 : 20,
//                 ),
//                 SizedBox(width: 8),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Attempt",
//                       style: TextStyle(
//                         fontSize: isTablet ? 12 : 10,
//                         color: Colors.grey[600],
//                       ),
//                     ),
//                     Text(
//                       "${controller.currentAttempt.value} / ${controller.maxAttempts.value}",
//                       style: TextStyle(
//                         fontSize: isTablet ? 18 : 16,
//                         fontWeight: FontWeight.bold,
//                         color: isCorrect ? Colors.green : attemptColor,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//
//             // Status Badge
//             Container(
//               padding: EdgeInsets.symmetric(
//                 horizontal: isTablet ? 16 : 12,
//                 vertical: isTablet ? 8 : 6,
//               ),
//               decoration: BoxDecoration(
//                 color: isCorrect
//                     ? Colors.green
//                     : (canRetry ? attemptColor : Colors.red),
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Text(
//                 isCorrect
//                     ? "✓ Correct"
//                     : (canRetry
//                         ? "${controller.attemptsRemaining.value} Left"
//                         : "No Retries"),
//                 style: TextStyle(
//                   fontSize: isTablet ? 14 : 12,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       );
//     });
//   }
//
//   // ═══════════════════════════════════════════════════════════
//   // CHAT CONTAINER
//   // ═══════════════════════════════════════════════════════════
//   Widget _buildChatContainer(BuildContext context, double width, bool isTablet,
//       Function(ChatMessage) insertMessage) {
//     return Container(
//       height: MediaQuery.of(context).size.height * 0.30,
//       decoration: BoxDecoration(
//         color: primary3Color,
//         borderRadius: BorderRadius.circular(10.px),
//       ),
//       child: Obx(() {
//         controller.count.value;
//         return Column(
//           children: [
//             // Messages List
//             Obx(() => Expanded(
//                   child: controller.messages.isNotEmpty
//                       ? AnimatedList(
//                           key: controller.listKey,
//                           padding: EdgeInsets.all(isTablet ? 20.px : 16.px),
//                           initialItemCount: controller.messages.length,
//                           physics: const BouncingScrollPhysics(),
//                           controller: controller.scrollControllerList,
//                           itemBuilder: (context, index, animation) {
//                             final msg = controller.messages[index];
//                             return SizeTransition(
//                               sizeFactor: animation,
//                               child: _buildMessageBubble(msg, isTablet),
//                             );
//                           },
//                         )
//                       : const Center(
//                           child: CircularProgressIndicator(
//                             color: newPrimaryColor,
//                           ),
//                         ),
//                 )),
//
//             // Input Section with Mic Button
//             _buildInputSection(width, isTablet, insertMessage),
//           ],
//         );
//       }),
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════
//   // INPUT SECTION - WITH DISABLED STATE
//   // ═══════════════════════════════════════════════════════════
//   Widget _buildInputSection(
//       double width, bool isTablet, Function(ChatMessage) insertMessage) {
//     return Obx(() {
//       final isEnabled = controller.isInputEnabled;
//
//       return Container(
//         decoration: BoxDecoration(
//           borderRadius:
//               BorderRadius.all(Radius.circular(isTablet ? 30.px : 10.px)),
//           border: Border.all(
//             color: isEnabled
//                 ? (isTablet ? Colors.cyan : Colors.black)
//                 : Colors.grey[400]!,
//             width: 1.px,
//           ),
//           color: isEnabled ? null : Colors.grey[200],
//         ),
//         padding: EdgeInsets.all(5),
//         child: Row(
//           children: [
//             // Text Field
//             Expanded(
//               child: AbsorbPointer(
//                 absorbing: !isEnabled,
//                 child: Opacity(
//                   opacity: isEnabled ? 1.0 : 0.5,
//                   child: CommonWidgets.commonTextField(
//                     contentPadding: EdgeInsets.symmetric(
//                       horizontal: 20.px,
//                       vertical: isTablet ? 15.px : 5.px,
//                     ),
//                     style: isTablet
//                         ? TextStyle(
//                             color: const Color(0xffFFFFFF),
//                             fontSize: 30.px,
//                             fontWeight: FontWeight.w300,
//                           )
//                         : MyTextStyle.whiteStyle14.copyWith(
//                             fontSize: 16.px,
//                             fontWeight: FontWeight.w700,
//                             color: Colors.black,
//                           ),
//                     controller: controller.answerController,
//                     fillColor:
//                         isTablet ? const Color(0xff333333) : primary3Color,
//                     focusNode: controller.focusNodeAnswer,
//                     filled: true,
//                     hintText: isEnabled
//                         ? 'Type or speak your answer'
//                         : 'No more attempts - Tap Next',
//                     hintStyle: isTablet
//                         ? TextStyle(
//                             color: const Color(0xffFFFFFF),
//                             fontSize: 22.px,
//                             fontWeight: FontWeight.w300,
//                           )
//                         : MyTextStyle.whiteStyle14.copyWith(
//                             fontSize: 16.px,
//                             fontWeight: FontWeight.w700,
//                             color: isEnabled ? Colors.black : Colors.grey,
//                           ),
//                   ),
//                 ),
//               ),
//             ),
//
//             // Action Buttons
//             Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // Microphone Button
//                 GestureDetector(
//                   onTap: isEnabled ? () => controller.startListening() : null,
//                   child: Opacity(
//                     opacity: isEnabled ? 1.0 : 0.4,
//                     child: Container(
//                       padding: EdgeInsets.all(isTablet ? 12.px : 10.px),
//                       margin: EdgeInsets.only(right: 8.px),
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: controller.isListening.value
//                             ? Colors.red
//                             : (isEnabled ? primaryColor : Colors.grey[400]),
//                         border: Border.all(
//                           width: 1.px,
//                           color: controller.isListening.value
//                               ? Colors.red
//                               : blackColor,
//                         ),
//                         boxShadow: controller.isListening.value
//                             ? [
//                                 BoxShadow(
//                                   color: Colors.red.withOpacity(0.5),
//                                   blurRadius: 10,
//                                   spreadRadius: 2,
//                                 ),
//                               ]
//                             : null,
//                       ),
//                       child: Icon(
//                         Icons.mic,
//                         color: controller.isListening.value
//                             ? whiteColor
//                             : (isEnabled ? blackColor : Colors.grey[600]),
//                         size: isTablet ? 24.px : 18.px,
//                       ),
//                     ),
//                   ),
//                 ),
//
//                 // Send Button
//                 Padding(
//                   padding: EdgeInsets.only(right: isTablet ? 10.px : 10),
//                   child: GestureDetector(
//                     onTap: isEnabled
//                         ? () async {
//                             if (controller.answerController.text.isNotEmpty) {
//                               insertMessage(ChatMessage(
//                                 text: controller.answerController.text,
//                                 isUser: true,
//                               ));
//                               controller.scrollToBottomList();
//                               controller.detailAnswer();
//                               controller.answerController.clear();
//                             } else {
//                               CommonWidgets.showMyToastMessage(
//                                   "Please type Answer..");
//                             }
//                           }
//                         : null,
//                     child: Opacity(
//                       opacity: isEnabled ? 1.0 : 0.4,
//                       child: Container(
//                         padding: EdgeInsets.all(isTablet ? 12.px : 10.px),
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: isEnabled ? primary4Color : Colors.grey[400],
//                           border: Border.all(width: 1.px, color: Colors.black),
//                         ),
//                         child: Center(
//                           child: Icon(
//                             Icons.send,
//                             color: isEnabled
//                                 ? secondaryColorOld
//                                 : Colors.grey[600],
//                             size: isTablet ? 24.px : 18.px,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       );
//     });
//   }
//
//   // ═══════════════════════════════════════════════════════════
//   // FORMULA CONTAINER
//   // ═══════════════════════════════════════════════════════════
//   Widget _buildFormulaContainer(double width, bool isTablet) {
//     return Obx(() => controller.formula.value.isNotEmpty
//         ? Container(
//             width: double.maxFinite,
//             padding: EdgeInsets.symmetric(
//               vertical: isTablet ? 20.px : 10.px,
//               horizontal: 20,
//             ),
//             decoration: BoxDecoration(
//               color: primary3Color,
//               borderRadius: BorderRadius.circular(15.px),
//               border: Border.all(color: primaryColor.withOpacity(0.3)),
//             ),
//             child: Row(
//               children: [
//                 Icon(Icons.lightbulb_outline, color: Colors.amber, size: 24),
//                 SizedBox(width: 12),
//                 Expanded(
//                   child: Text(
//                     controller.formula.value,
//                     style: MyTextStyle.whiteStyle14.copyWith(
//                       fontSize: isTablet ? 18.px : 14.px,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.black87,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           )
//         : SizedBox.shrink());
//   }
//
//   // ═══════════════════════════════════════════════════════════
//   // NEXT BUTTON - WITH PROPER STATE
//   // ═══════════════════════════════════════════════════════════
//   Widget _buildNextButton(double width, bool isTablet) {
//     return Obx(() {
//       final canRetry = controller.canRetry.value;
//       final isCorrect = controller.isCorrectAnswer.value;
//       final hasNext = controller.hasNextQuestion.value;
//
//       return Row(
//         mainAxisAlignment: MainAxisAlignment.end,
//         children: [
//           // Show "Next" button more prominently when can't retry
//           InkWell(
//             onTap: () {
//               if (hasNext) {
//                 controller.loadNextQuestion();
//               } else {
//                 // Lesson completed
//                 Get.back();
//               }
//             },
//             child: Container(
//               padding: EdgeInsets.symmetric(
//                 horizontal: isTablet ? 24 : 16,
//                 vertical: isTablet ? 12 : 8,
//               ),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(12),
//                 color: (!canRetry || isCorrect) ? primaryColor : Colors.white,
//                 border: Border.all(
//                   width: (!canRetry || isCorrect) ? 2 : 1,
//                   color: (!canRetry || isCorrect) ? primaryColor : Colors.black,
//                 ),
//                 boxShadow: (!canRetry || isCorrect)
//                     ? [
//                         BoxShadow(
//                           color: primaryColor.withOpacity(0.3),
//                           blurRadius: 8,
//                           offset: Offset(0, 2),
//                         ),
//                       ]
//                     : null,
//               ),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Text(
//                     hasNext ? StringConstants.next : "Finish",
//                     style: MyTextStyle.titleStyleCustom(
//                       isTablet ? 20 : 16,
//                       (!canRetry || isCorrect)
//                           ? FontWeight.bold
//                           : FontWeight.w400,
//                       Colors.black,
//                     ),
//                   ),
//                   SizedBox(width: isTablet ? 12.px : 8.px),
//                   Icon(
//                     hasNext ? Icons.arrow_forward : Icons.check,
//                     size: isTablet ? 24 : 20,
//                     color: Colors.black,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       );
//     });
//   }
//
//   // ═══════════════════════════════════════════════════════════
//   // MESSAGE BUBBLE
//   // ═══════════════════════════════════════════════════════════
//   Widget _buildMessageBubble(ChatMessage msg, bool isTablet) {
//     return Align(
//       alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
//       child: Container(
//         margin: EdgeInsets.symmetric(vertical: isTablet ? 12.px : 8.px),
//         padding: EdgeInsets.symmetric(
//           horizontal: isTablet ? 20.px : 16.px,
//           vertical: isTablet ? 16.px : 12.px,
//         ),
//         constraints: BoxConstraints(maxWidth: isTablet ? 500 : 280),
//         decoration: BoxDecoration(
//           gradient: msg.isUser
//               ? LinearGradient(
//                   colors: [newPrimaryColor.withOpacity(0.8), newPrimaryColor],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 )
//               : LinearGradient(
//                   colors: [newSecondColor.withOpacity(0.9), newSecondColor],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(20.px),
//             topRight: Radius.circular(20.px),
//             bottomLeft:
//                 msg.isUser ? Radius.circular(20.px) : Radius.circular(4.px),
//             bottomRight:
//                 msg.isUser ? Radius.circular(4.px) : Radius.circular(20.px),
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: (msg.isUser ? newPrimaryColor : newSecondColor)
//                   .withOpacity(0.3),
//               blurRadius: 8,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         child: SelectableText(
//           msg.options != null && msg.options!.isNotEmpty
//               ? "${msg.text}\n\nOptions: ${msg.options}"
//               : msg.text,
//           style: MyTextStyle.titleStyleCustom(
//             isTablet ? 18 : 16,
//             FontWeight.w400,
//             msg.isUser ? Colors.black : Colors.white,
//           ),
//           textAlign: TextAlign.start,
//         ),
//       ),
//     );
//   }
// }
