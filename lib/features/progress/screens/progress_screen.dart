import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/section_header.dart';
import '../../../data/mock/mock_data.dart';
import '../../parent/widgets/parent_bottom_nav.dart';
import '../../therapist/widgets/therapist_bottom_nav.dart';
import '../widgets/progress_header.dart';
import '../widgets/recording_tile.dart';
import '../widgets/skill_breakdown_card.dart';
import '../widgets/stat_card.dart';
import '../widgets/weekly_progress_card.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key, this.isTherapistView = false});

  final bool isTherapistView;

  @override
  Widget build(BuildContext context) {
    final child = MockData.children.first;
    final summary = MockData.progressSummary;

    return AppScaffold(
      appBar: AppBar(
        title: Text(isTherapistView ? 'Reports' : 'Progress'),
      ),
      bottomNavigationBar: isTherapistView
          ? const TherapistBottomNav(currentIndex: 2)
          : const ParentBottomNav(currentIndex: 2),
      child: ListView(
        children: [
          ProgressHeader(
            title: isTherapistView ? 'All Children' : '${child.name}\'s Progress',
            subtitle: isTherapistView ? 'Weekly summary' : '${child.level} • ${child.age} yrs',
            progress: summary.overall,
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              StatCard(
                title: 'Sessions',
                value: '18',
                icon: Icons.record_voice_over_rounded,
                color: AppColors.primary,
                subtitle: 'This month',
              ),
              StatCard(
                title: 'Avg Score',
                value: '84%',
                icon: Icons.emoji_events_rounded,
                color: AppColors.accentGreen,
                subtitle: 'Last 7 days',
              ),
              StatCard(
                title: 'Streak',
                value: '4 days',
                icon: Icons.local_fire_department_rounded,
                color: AppColors.accentPink,
                subtitle: 'Keep it up!',
              ),
            ],
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          WeeklyProgressCard(progress: MockData.weeklyProgress),
          const SizedBox(height: AppSizes.sectionSpacing),
          SectionHeader(title: 'Language Progress'),
          SkillBreakdownCard(
            title: 'English vs Tamil',
            items: [
              SkillBreakdownItem(
                label: 'English',
                value: summary.english,
                color: AppColors.primary,
              ),
              SkillBreakdownItem(
                label: 'Tamil',
                value: summary.tamil,
                color: AppColors.accentPurple,
              ),
            ],
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          SectionHeader(title: 'Practice Breakdown'),
          SkillBreakdownCard(
            title: 'Words vs Sentences',
            items: [
              SkillBreakdownItem(
                label: 'Words',
                value: summary.word,
                color: AppColors.accentGreen,
              ),
              SkillBreakdownItem(
                label: 'Sentences',
                value: summary.sentence,
                color: AppColors.accentPink,
              ),
            ],
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          SectionHeader(title: 'Recent Activity'),
          ...MockData.recordings.take(3).map(
                (recording) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: RecordingTile(recording: recording),
                ),
              ),
        ],
      ),
    );
  }
}
