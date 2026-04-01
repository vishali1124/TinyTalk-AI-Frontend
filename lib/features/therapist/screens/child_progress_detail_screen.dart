import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/section_header.dart';
import '../../../data/mock/mock_data.dart';
import '../../../data/models/navigation_args.dart';
import '../../progress/widgets/progress_header.dart';
import '../../progress/widgets/skill_breakdown_card.dart';
import '../../progress/widgets/stat_card.dart';
import '../../progress/widgets/weekly_progress_card.dart';
import '../widgets/alert_card.dart';
import '../../progress/widgets/recording_tile.dart';

class ChildProgressDetailScreen extends StatelessWidget {
  const ChildProgressDetailScreen({super.key, required this.args});

  final ChildDetailArgs args;

  @override
  Widget build(BuildContext context) {
    final child = args.child;
    final summary = MockData.progressSummary;

    return AppScaffold(
      appBar: AppBar(
        title: Text('${child.name}\'s Progress'),
      ),
      child: ListView(
        children: [
          ProgressHeader(
            title: child.name,
            subtitle: '${child.level} • ${child.age} yrs',
            progress: summary.overall,
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              StatCard(
                title: 'Avg Score',
                value: '84%',
                icon: Icons.emoji_events_rounded,
                color: AppColors.accentGreen,
                subtitle: 'Last 7 days',
              ),
              StatCard(
                title: 'Sessions',
                value: '6',
                icon: Icons.record_voice_over_rounded,
                color: AppColors.primary,
                subtitle: 'This week',
              ),
            ],
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          WeeklyProgressCard(progress: MockData.weeklyProgress),
          const SizedBox(height: AppSizes.sectionSpacing),
          const AlertCard(
            title: 'Focus Area',
            message: 'Sentence pacing needs extra practice this week.',
            icon: Icons.lightbulb_rounded,
            color: AppColors.secondary,
          ),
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
          SectionHeader(title: 'Recent Recordings'),
          ...MockData.recordings.map(
            (recording) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: RecordingTile(recording: recording, showReviewLabel: true),
            ),
          ),
        ],
      ),
    );
  }
}
