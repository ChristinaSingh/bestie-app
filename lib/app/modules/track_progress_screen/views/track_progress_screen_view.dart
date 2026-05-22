// ──────────────────────────────────────────────────────────────────────────────
//  track_progress_screen_view.dart
//  Place in: lib/app/modules/track_progress_screen/views/
// ──────────────────────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/app_bar.dart';
import '../../../common/colors.dart';
import '../../../common/text_styles.dart';
import '../controllers/track_progress_screen_controller.dart';

// ─── colour helpers ──────────────────────────────────────────────────────────
const _teal = progressColor;
const _accent = primaryColor;
const _orange = secondaryColor;
const _card = primary3Color;

// ─────────────────────────────────────────────────────────────────────────────
class TrackProgressScreenView extends GetView<TrackProgressScreenController> {
  const TrackProgressScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softWhiteNEw,
      extendBody: true,
      appBar: buildAppBar(context),
      body: Obx(() {
        if (controller.isLoading) {
          return const Center(
            child: CircularProgressIndicator(strokeWidth: 2, color: _teal),
          );
        }
        return RefreshIndicator(
          color: _teal,
          onRefresh: controller.fetchAll,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _pageHeader()),
              SliverToBoxAdapter(child: _tabBar()),
              SliverToBoxAdapter(child: _tabBody(context)),
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),
        );
      }),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  //  PAGE HEADER
  // ──────────────────────────────────────────────────────────────────────────
  Widget _pageHeader() {
    return Padding(
      padding: EdgeInsets.fromLTRB(24.px, 28.px, 24.px, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Track Progress',
            style: MyTextStyle.whiteStyle18.copyWith(
              fontSize: 24.px,
              fontWeight: FontWeight.w800,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 4.px),
          Text(
            'Your complete learning journey',
            style: TextStyle(
              fontFamily: 'poppinsLight',
              color: Colors.black87,
              fontSize: 15.px,             // ← bigger (was 13)
              fontWeight: FontWeight.w300, // ← thin
            ),
          ),
          SizedBox(height: 20.px),
          Obx(() {
            final o = controller.overallProgress.value;
            if (o == null) return const SizedBox.shrink();
            return _heroCard(o);
          }),
          SizedBox(height: 8.px),
        ],
      ),
    );
  }

  Widget _heroCard(OverallProgress o) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18.px),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_teal, Color(0xff0a5254)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22.px),
        boxShadow: [
          BoxShadow(
            color: _teal.withOpacity(0.35),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _avatarCircle(),
              SizedBox(width: 12.px),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      o.confidenceLabel,
                      style: TextStyle(
                        fontFamily: 'poppinsLight',
                        color: Colors.white,
                        fontSize: 18.px,             // ← bigger (was 16)
                        fontWeight: FontWeight.w300, // ← thin
                      ),
                    ),
                    Text(
                      'Confidence score: ${o.confidenceScore}/100',
                      style: TextStyle(
                        fontFamily: 'poppinsLight',
                        color: Colors.white,
                        fontSize: 14.px,             // ← bigger (was 12)
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
              ),
              _levelBadge(o.confidenceScore),
            ],
          ),
          SizedBox(height: 14.px),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: (o.confidenceScore / 100).clamp(0.0, 1.0),
              backgroundColor: Colors.white24,
              valueColor: const AlwaysStoppedAnimation<Color>(_accent),
              minHeight: 8,
            ),
          ),
          SizedBox(height: 14.px),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _miniStat('❓', '${o.totalQuestionsAnswered}', 'Questions'),
              _vDivider(),
              _miniStat('✅', '${o.totalCorrectAnswers}', 'Correct'),
              _vDivider(),
              _miniStat(
                  '🎯', '${o.overallAccuracy.toStringAsFixed(1)}%', 'Accuracy'),
            ],
          ),
          SizedBox(height: 10.px),
          Text(
            '🕒 Last active: ${o.lastActive}',
            style: TextStyle(
              fontFamily: 'poppinsLight',
              color: Colors.white,
              fontSize: 13.px,             // ← bigger (was 12)
              fontWeight: FontWeight.w300,
            ),
          ),
        ],
      ),
    );
  }

  Widget _avatarCircle() {
    return Container(
      width: 48.px,
      height: 48.px,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(0.18),
        border: Border.all(color: _accent.withOpacity(0.6), width: 2),
      ),
      child: Center(
        child: Text(
          '𑣲𝐁',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.px,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }

  Widget _levelBadge(int score) {
    String label;
    Color color;
    if (score < 20) {
      label = 'Starter';
      color = Colors.white70;
    } else if (score < 50) {
      label = 'Learner';
      color = Colors.lightBlue;
    } else if (score < 75) {
      label = 'Fluent';
      color = Colors.green;
    } else {
      label = 'Expert';
      color = Colors.amber;
    }
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.px, vertical: 5.px),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12.px),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'poppinsLight',
          color: color,
          fontSize: 12.px,             // ← bigger (was 11)
          fontWeight: FontWeight.w300, // ← thin
        ),
      ),
    );
  }

  Widget _miniStat(String emoji, String value, String label) {
    return Column(
      children: [
        Text(emoji, style: TextStyle(fontSize: 20.px)),
        SizedBox(height: 2.px),
        Text(
          value,
          style: TextStyle(
            fontFamily: 'poppinsLight',
            color: Colors.white,
            fontSize: 18.px,             // ← bigger (was 16)
            fontWeight: FontWeight.w300, // ← thin
          ),
        ),
        SizedBox(height: 2.px),
        Text(
          label,
          style: TextStyle(
            fontFamily: 'poppinsLight',
            color: Colors.white,
            fontSize: 13.px,             // ← bigger (was 12)
            fontWeight: FontWeight.w300, // ← thin
          ),
        ),
      ],
    );
  }

  Widget _vDivider() => Container(
    width: 1,
    height: 36.px,
    color: Colors.white60,
  );

  // ──────────────────────────────────────────────────────────────────────────
  //  TAB BAR
  // ──────────────────────────────────────────────────────────────────────────
  Widget _tabBar() {
    final tabs = [
      ('🌐', 'Overview'),
      ('💬', 'AI Chat'),
      ('📘', 'Lessons'),
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.px, vertical: 14.px),
      child: Obx(() => Row(
        children: List.generate(tabs.length, (i) {
          final selected = controller.activeTab.value == i;
          return Expanded(
            child: GestureDetector(
              onTap: () => controller.setTab(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: EdgeInsets.only(right: i < 2 ? 8.px : 0),
                padding: EdgeInsets.symmetric(vertical: 10.px),
                decoration: BoxDecoration(
                  color: selected ? _accent : _card,
                  borderRadius: BorderRadius.circular(14.px),
                  border: Border.all(
                    color: selected ? _accent : Colors.transparent,
                    width: 1.5,
                  ),
                  boxShadow: selected
                      ? [
                    BoxShadow(
                      color: _accent.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    )
                  ]
                      : [],
                ),
                child: Column(
                  children: [
                    Text(tabs[i].$1, style: TextStyle(fontSize: 20.px)),
                    SizedBox(height: 2.px),
                    Text(
                      tabs[i].$2,
                      style: TextStyle(
                        color: selected ? Colors.black : Colors.black87,
                        fontSize: 12.px,
                        fontWeight:
                        selected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      )),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  //  TAB BODY
  // ──────────────────────────────────────────────────────────────────────────
  Widget _tabBody(BuildContext context) {
    return Obx(() {
      switch (controller.activeTab.value) {
        case 0:
          return _overviewTab(context);
        case 1:
          return _chatTab(context);
        case 2:
          return _lessonsTab(context);
        default:
          return const SizedBox.shrink();
      }
    });
  }

  // ──────────────────────────────────────────────────────────────────────────
  //  TAB 0 – OVERVIEW
  // ──────────────────────────────────────────────────────────────────────────
  Widget _overviewTab(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.px),
      child: Column(
        children: [
          Obx(() {
            final c = controller.chatStats.value;
            final l = controller.lessonOverallStats.value;
            final q = controller.quizStats.value;

            return GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12.px,
              mainAxisSpacing: 12.px,
              childAspectRatio: 1.3,
              children: [
                _quickStatCard(
                  emoji: '💬',
                  label: 'AI Messages',
                  value: '${c?.totalMessages ?? 0}',
                  color: _teal,
                ),
                _quickStatCard(
                  emoji: '📚',
                  label: 'Words Learned',
                  value: '${c?.wordsLearned ?? 0}',
                  color: const Color(0xff6c5ce7),
                ),
                _quickStatCard(
                  emoji: '📘',
                  label: 'Lessons Done',
                  value: '${l?.lessonsCompleted ?? 0}',
                  color: const Color(0xff00b894),
                ),
                _quickStatCard(
                  emoji: '🎯',
                  label: 'Quiz Accuracy',
                  value: '${(q?.accuracyPercent ?? 0).toStringAsFixed(1)}%',
                  color: _orange,
                ),
              ],
            );
          }),

          SizedBox(height: 20.px),

          Obx(() {
            final a = controller.assessmentStats.value;
            if (a == null) return const SizedBox.shrink();
            return _assessmentCard(a);
          }),
        ],
      ),
    );
  }

  Widget _quickStatCard({
    required String emoji,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(14.px),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(18.px),
        border: Border.all(color: color.withOpacity(0.3), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(emoji, style: TextStyle(fontSize: 22.px)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 22.px,             // ← bigger (was 20)
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                label,
                style: TextStyle(
                  fontFamily: 'poppinsLight',
                  color: Colors.black87,
                  fontSize: 13.px,             // ← bigger (was 12)
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _assessmentCard(AssessmentStats a) {
    return Container(
      padding: EdgeInsets.all(16.px),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(20.px),
        border: Border.all(color: _accent.withOpacity(0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('📊', style: TextStyle(fontSize: 18.px)),
              SizedBox(width: 8.px),
              Text(
                'Latest Assessment',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 15.px,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              _badgePill(a.assessedLevel.toUpperCase(), _teal),
            ],
          ),
          SizedBox(height: 4.px),
          Text(
            'Assessed: ${a.assessedAt}',
            style: TextStyle(
              fontFamily: 'poppinsLight',
              color: Colors.black87,
              fontSize: 12.px,             // ← bigger (was 11)
              fontWeight: FontWeight.w300,
            ),
          ),
          SizedBox(height: 14.px),
          _scoreRow('Grammar', a.grammarScore, Colors.blue),
          SizedBox(height: 8.px),
          _scoreRow('Vocabulary', a.vocabularyScore, Colors.purple),
          SizedBox(height: 8.px),
          _scoreRow('Fluency', a.fluencyScore, Colors.green),
          SizedBox(height: 8.px),
          _scoreRow('Overall', a.overallScore, _orange, highlight: true),
        ],
      ),
    );
  }

  Widget _scoreRow(String label, double val, Color color,
      {bool highlight = false}) {
    return Row(
      children: [
        SizedBox(
          width: 82.px,
          child: Text(
            label,
            style: TextStyle(
              fontFamily: 'poppinsLight',
              color: highlight ? Colors.black : Colors.grey.shade700,
              fontSize: 13.px,             // ← bigger (was 12)
              fontWeight: FontWeight.w300, // ← thin
            ),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: (val / 100).clamp(0.0, 1.0),
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: highlight ? 9 : 7,
            ),
          ),
        ),
        SizedBox(width: 8.px),
        Text(
          '${val.toInt()}',
          style: TextStyle(
            fontFamily: 'poppinsLight',
            color: Colors.black,
            fontSize: 13.px,             // ← bigger (was 12)
            fontWeight: FontWeight.w300, // ← thin
          ),
        ),
      ],
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  //  TAB 1 – AI CHAT
  // ──────────────────────────────────────────────────────────────────────────
  Widget _chatTab(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.px),
      child: Obx(() {
        final c = controller.chatStats.value;
        if (c == null)
          return _emptyState('Start chatting to see your AI progress!');

        return Column(
          children: [
            _confidenceArc(c),
            SizedBox(height: 20.px),

            _sectionTitle('📈 Chat Statistics'),
            SizedBox(height: 12.px),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 10.px,
              mainAxisSpacing: 10.px,
              childAspectRatio: 1.0,
              children: [
                _chatStat('💬', '${c.totalMessages}', 'Messages'),
                _chatStat('✅', '${c.chatAccuracy.toInt()}%', 'Accuracy'),
                _chatStat('📚', '${c.wordsLearned}', 'Words'),
                _chatStat('✍️', '${c.sentencesImproved}', 'Sentences'),
                _chatStat('💡', '${c.meaningsLearned}', 'Meanings'),
                _chatStat('🎭', '${c.dialogsCompleted}', 'Dialogs'),
              ],
            ),

            _correctionBanner(c.totalCorrections),
            SizedBox(height: 20.px),

            Obx(() {
              final a = controller.assessmentStats.value;
              if (a == null) return const SizedBox.shrink();
              return _assessmentCard(a);
            }),
          ],
        );
      }),
    );
  }

  Widget _confidenceArc(ChatStats c) {
    return Container(
      padding: EdgeInsets.all(16.px),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_teal, Color(0xff0a5254)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20.px),
        boxShadow: [
          BoxShadow(
              color: _teal.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text('🤖', style: TextStyle(fontSize: 20.px)),
              SizedBox(width: 8.px),
              Text(
                'AI Chat Progress',
                style: TextStyle(
                  fontFamily: 'poppinsLight',
                  color: Colors.white,
                  fontSize: 17.px,             // ← bigger (was 15)
                  fontWeight: FontWeight.w300, // ← thin
                ),
              ),
              const Spacer(),
              _badgePill(c.confidenceLabel, _accent, textColor: Colors.white),
            ],
          ),
          SizedBox(height: 12.px),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: (c.confidenceScore / 100).clamp(0.0, 1.0),
                    backgroundColor: Colors.white24,
                    valueColor: const AlwaysStoppedAnimation<Color>(_accent),
                    minHeight: 10,
                  ),
                ),
              ),
              SizedBox(width: 10.px),
              Text(
                '${c.confidenceScore}/100',
                style: TextStyle(
                  fontFamily: 'poppinsLight',
                  color: Colors.white,
                  fontSize: 15.px,             // ← bigger (was 14)
                  fontWeight: FontWeight.w300, // ← thin
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _chatStat(String emoji, String value, String label) {
    return Container(
      padding: EdgeInsets.all(10.px),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(14.px),
        border: Border.all(color: _accent.withOpacity(0.25)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: TextStyle(fontSize: 20.px)),
          SizedBox(height: 4.px),
          Text(
            value,
            style: TextStyle(
              color: Colors.black,
              fontSize: 17.px,             // ← bigger (was 16)
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'poppinsLight',
              color: Colors.black,
              fontSize: 13.px,             // ← bigger (was 12)
              fontWeight: FontWeight.w300, // ← thin
            ),
          ),
        ],
      ),
    );
  }

  Widget _correctionBanner(int total) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.px, vertical: 12.px),
      decoration: BoxDecoration(
        color: total == 0 ? Colors.green.shade50 : Colors.amber.shade50,
        borderRadius: BorderRadius.circular(14.px),
        border: Border.all(
          color: total == 0 ? Colors.green.shade300 : Colors.amber.shade300,
        ),
      ),
      child: Row(
        children: [
          Text(total == 0 ? '🌟' : '💡', style: TextStyle(fontSize: 20.px)),
          SizedBox(width: 10.px),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  total == 0
                      ? 'Perfect! No corrections needed'
                      : '$total grammar corrections made',
                  style: TextStyle(
                    fontFamily: 'poppinsLight',
                    color: total == 0
                        ? Colors.green.shade700
                        : Colors.amber.shade800,
                    fontSize: 15.px,             // ← bigger (was 13)
                    fontWeight: FontWeight.w300, // ← thin
                  ),
                ),
                Text(
                  total == 0
                      ? 'Your grammar has been flawless!'
                      : 'Keep improving your English!',
                  style: TextStyle(
                    fontFamily: 'poppinsLight',
                    color: total == 0
                        ? Colors.green.shade600
                        : Colors.amber.shade700,
                    fontSize: 13.px,             // ← bigger (was 11)
                    fontWeight: FontWeight.w300, // ← thin
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  //  TAB 2 – LESSONS
  // ──────────────────────────────────────────────────────────────────────────
  Widget _lessonsTab(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.px),
      child: Obx(() {
        final ls = controller.lessonOverallStats.value;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (ls != null) ...[
              _lessonSummaryBanner(ls),
              SizedBox(height: 20.px),
            ],

            if (controller.appLessons.isNotEmpty) ...[
              _sectionTitle('📱 App Lessons'),
              SizedBox(height: 10.px),
              ...controller.appLessons
                  .map((l) => _lessonCard(l, Colors.purple)),
              SizedBox(height: 20.px),
            ],

            if (controller.lessonDetails.isNotEmpty) ...[
              _sectionTitle('📖 Grammar Lessons'),
              SizedBox(height: 10.px),
              ...controller.lessonDetails.map((l) => _lessonCard(l, _teal)),
              SizedBox(height: 20.px),
            ],

            if (controller.excelLessons.isNotEmpty) ...[
              _sectionTitle('📊 Excel Lessons'),
              SizedBox(height: 10.px),
              ...controller.excelLessons
                  .map((l) => _lessonCard(l, const Color(0xff00b894))),
              SizedBox(height: 20.px),
            ],

            Obx(() {
              final q = controller.quizStats.value;
              if (q == null || q.lessonsDetail.isEmpty) {
                return const SizedBox.shrink();
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle('🧠 AI Quiz Progress'),
                  SizedBox(height: 10.px),
                  _quizSummaryCard(q),
                  SizedBox(height: 10.px),
                  ...q.lessonsDetail.map((l) => _lessonCard(l, _orange)),
                ],
              );
            }),

            if (controller.appLessons.isEmpty &&
                controller.lessonDetails.isEmpty &&
                controller.excelLessons.isEmpty)
              _emptyState(
                  'No lessons started yet.\nBegin learning to track progress!'),
          ],
        );
      }),
    );
  }

  Widget _lessonSummaryBanner(LessonOverallStats ls) {
    return Container(
      padding: EdgeInsets.all(16.px),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xff00b894), Color(0xff00695c)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20.px),
        boxShadow: [
          BoxShadow(
              color: const Color(0xff00b894).withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text('📘', style: TextStyle(fontSize: 22.px)),
              SizedBox(width: 8.px),
              Text(
                'Lesson Overview',
                style: TextStyle(
                  fontFamily: 'poppinsLight',
                  color: Colors.white,
                  fontSize: 18.px,             // ← bigger (was 16)
                  fontWeight: FontWeight.w300, // ← thin
                ),
              ),
            ],
          ),
          SizedBox(height: 14.px),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _miniStat('🚀', '${ls.lessonsStarted}', 'Started'),
              _vDivider(),
              _miniStat('🏆', '${ls.lessonsCompleted}', 'Completed'),
              _vDivider(),
              _miniStat('❓', '${ls.questionsAnswered}', 'Answered'),
              _vDivider(),
              _miniStat(
                  '🎯', '${ls.lessonAccuracy.toStringAsFixed(1)}%', 'Accuracy'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _lessonCard(LessonDetail l, Color accentColor) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.px),
      child: Container(
        padding: EdgeInsets.all(14.px),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18.px),
          border: Border.all(color: accentColor.withOpacity(0.25), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44.px,
                  height: 44.px,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: accentColor.withOpacity(0.12),
                    border: Border.all(
                        color: accentColor.withOpacity(0.35), width: 1.5),
                  ),
                  child: Center(
                    child: Text(
                      _lessonEmoji(l.source),
                      style: TextStyle(fontSize: 20.px),
                    ),
                  ),
                ),
                SizedBox(width: 12.px),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.displayTitle,
                        style: TextStyle(
                          fontFamily: 'poppinsLight',
                          color: Colors.black,
                          fontSize: 15.px,             // ← bigger (was 14)
                          fontWeight: FontWeight.w300, // ← thin
                        ),
                      ),
                      SizedBox(height: 2.px),
                      Row(
                        children: [
                          _badgePill(l.sourceLabel, accentColor,
                              fontSize: 10.px),     // ← bigger (was 9.5)
                          if (l.completed) ...[
                            SizedBox(width: 6.px),
                            _badgePill('✓ Done', Colors.green,
                                fontSize: 10.px),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${l.accuracyPercent.toStringAsFixed(1)}%',
                      style: TextStyle(
                        fontFamily: 'poppinsLight',
                        color: accentColor,
                        fontSize: 18.px,             // ← bigger (was 16)
                        fontWeight: FontWeight.w300, // ← thin
                      ),
                    ),
                    Text(
                      'accuracy',
                      style: TextStyle(
                        fontFamily: 'poppinsLight',
                        color: Colors.black87,
                        fontSize: 11.px,             // ← bigger (was 10)
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 12.px),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: (l.completionPercent / 100).clamp(0.0, 1.0),
                      backgroundColor: Colors.grey.shade100,
                      valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                      minHeight: 7,
                    ),
                  ),
                ),
                SizedBox(width: 8.px),
                Text(
                  '${l.completionPercent.toStringAsFixed(1)}%',
                  style: TextStyle(
                    fontFamily: 'poppinsLight',
                    color: accentColor,
                    fontSize: 12.px,             // ← bigger (was 11)
                    fontWeight: FontWeight.w300, // ← thin
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.px),
            Row(
              children: [
                _infoChip(
                    '${l.questionsAnswered}/${l.totalQuestions}', '📝 Q\'s'),
                SizedBox(width: 8.px),
                _infoChip('${l.correctAnswers}', '✅ Correct'),
                if (l.lastQuestion != null && l.lastQuestion!.isNotEmpty) ...[
                  SizedBox(width: 8.px),
                  Expanded(
                    child: Text(
                      'Last: ${l.lastQuestion}',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'poppinsLight',
                        color: Colors.black87,
                        fontSize: 11.px,             // ← bigger (was 9.5)
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _quizSummaryCard(QuizStats q) {
    return Container(
      padding: EdgeInsets.all(14.px),
      decoration: BoxDecoration(
        color: _orange.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16.px),
        border: Border.all(color: _orange.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _miniStatDark('🧩', '${q.lessonsAttempted}', 'Quizzes'),
          _vDividerDark(),
          _miniStatDark('❓', '${q.questionsAnswered}', 'Q\'s'),
          _vDividerDark(),
          _miniStatDark('✅', '${q.correctAnswers}', 'Correct'),
          _vDividerDark(),
          _miniStatDark(
              '🎯', '${q.accuracyPercent.toStringAsFixed(1)}%', 'Acc.'),
        ],
      ),
    );
  }

  Widget _miniStatDark(String emoji, String val, String label) => Column(
    children: [
      Text(emoji, style: TextStyle(fontSize: 13.px)),
      Text(
        val,
        style: TextStyle(
          fontFamily: 'poppinsLight',
          color: Colors.black,
          fontSize: 17.px,             // ← bigger (was 16)
          fontWeight: FontWeight.w300, // ← thin
        ),
      ),
      Text(
        label,
        style: TextStyle(
          fontFamily: 'poppinsLight',
          color: Colors.black87,
          fontSize: 11.px,             // ← bigger (was 10)
          fontWeight: FontWeight.w300,
        ),
      ),
    ],
  );

  Widget _vDividerDark() => Container(
    width: 1,
    height: 32.px,
    color: Colors.grey.shade200,
  );

  // ──────────────────────────────────────────────────────────────────────────
  //  SHARED HELPERS
  // ──────────────────────────────────────────────────────────────────────────

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        color: Colors.black,
        fontSize: 15.px,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _badgePill(String label, Color color,
      {double? fontSize, Color? textColor}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 3.px),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(10.px),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'poppinsLight',
          color: textColor ?? color,
          fontSize: fontSize ?? 11.px,    // ← bigger default (was 10)
          fontWeight: FontWeight.w300,    // ← thin
        ),
      ),
    );
  }

  Widget _infoChip(String value, String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 3.px),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8.px),
      ),
      child: Text(
        '$label $value',
        style: TextStyle(
          fontFamily: 'poppinsLight',
          color: Colors.grey.shade700,
          fontSize: 11.px,             // ← bigger (was 10)
          fontWeight: FontWeight.w300,
        ),
      ),
    );
  }

  Widget _emptyState(String message) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 40.px),
      child: Center(
        child: Column(
          children: [
            Text('🌱', style: TextStyle(fontSize: 48.px)),
            SizedBox(height: 16.px),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'poppinsLight',
                color: Colors.black87,
                fontSize: 16.px,             // ← bigger (was 14)
                fontWeight: FontWeight.w300, // ← thin
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _lessonEmoji(String source) {
    switch (source) {
      case 'excel_lesson':
        return '📊';
      case 'app_lesson':
        return '📱';
      case 'ai_quiz':
        return '🧠';
      default:
        return '📖';
    }
  }
}