import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/illustration_placeholder.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/rounded_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../data/mock/mock_data.dart';
import '../../../data/models/app_enums.dart';
import '../../parent/widgets/parent_bottom_nav.dart';

class ParentDashboardScreen extends StatelessWidget {
  const ParentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final parent = MockData.parentProfile;
    return AppScaffold(
      appBar: AppBar(
        title: Text('Hello, ${parent.name.split(' ').first}!'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: CircleAvatar(
              backgroundColor: AppColors.accentPink,
              child: Icon(Icons.person_rounded, color: Colors.white),
            ),
          )
        ],
      ),
      bottomNavigationBar: const ParentBottomNav(currentIndex: 0),
      child: ListView(
        children: [
          RoundedCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Today\'s Focus',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Quick word practice in English and Tamil.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                PrimaryButton(
                  label: 'Start Practice',
                  icon: Icons.play_arrow_rounded,
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.childSelection);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          const IllustrationPlaceholder(
            label: 'Daily Motivation',
            icon: Icons.emoji_events_rounded,
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          SectionHeader(
            title: 'Children',
            actionLabel: 'Add Child',
            onAction: () {
              Navigator.pushNamed(context, AppRoutes.addChild);
            },
          ),
          ...MockData.children.map(
            (child) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: RoundedCard(
                onTap: () => Navigator.pushNamed(context, AppRoutes.childSelection),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: AppColors.accentPurple.withOpacity(0.4),
                      child: Text(
                        child.name.substring(0, 1),
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            child.name,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                          Text('${child.age} yrs • ${child.level}'),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          SectionHeader(
            title: 'Progress Snapshot',
            actionLabel: 'View All',
            onAction: () => Navigator.pushNamed(context, AppRoutes.parentProgress),
          ),
          RoundedCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Overall Completion',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: LinearProgressIndicator(
                    value: MockData.progressSummary.overall,
                    minHeight: 12,
                    backgroundColor: AppColors.divider,
                    color: AppColors.accentGreen,
                  ),
                ),
                const SizedBox(height: 8),
                Text('${(MockData.progressSummary.overall * 100).round()}% completed'),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          SectionHeader(
            title: 'Recent Recordings',
            actionLabel: 'Open',
            onAction: () => Navigator.pushNamed(context, AppRoutes.parentRecordings),
          ),
          ...MockData.recordings.take(2).map(
            (recording) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: RoundedCard(
                child: Row(
                  children: [
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.play_arrow_rounded, color: AppColors.primary),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            recording.expectedText,
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          Text('${recording.language.label} • Score ${(recording.score * 100).round()}%'),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
