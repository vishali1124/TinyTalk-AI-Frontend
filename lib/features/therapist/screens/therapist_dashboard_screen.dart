import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/section_header.dart';
import '../../../data/mock/mock_data.dart';
import '../../../data/models/navigation_args.dart';
import '../../therapist/widgets/alert_card.dart';
import '../../therapist/widgets/dashboard_summary_card.dart';
import '../../progress/widgets/recording_tile.dart';
import '../../therapist/widgets/therapist_bottom_nav.dart';
import '../../therapist/widgets/therapist_child_card.dart';

class TherapistDashboardScreen extends StatefulWidget {
  const TherapistDashboardScreen({super.key});

  @override
  State<TherapistDashboardScreen> createState() => _TherapistDashboardScreenState();
}

class _TherapistDashboardScreenState extends State<TherapistDashboardScreen> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final therapist = MockData.therapistProfile;
    final children = MockData.children;
    final attentionChildren = MockData.children.take(2).toList();
    final recordings = MockData.recordings;

    return AppScaffold(
      appBar: AppBar(
        title: Text('Dr. ${therapist.name.split(' ').last}'),
      ),
      bottomNavigationBar: const TherapistBottomNav(currentIndex: 0),
      child: ListView(
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              DashboardSummaryCard(
                title: 'Pending Reviews',
                value: '6',
                icon: Icons.fact_check_rounded,
                color: AppColors.primary,
                subtitle: 'Needs scoring',
              ),
              DashboardSummaryCard(
                title: 'Avg Accuracy',
                value: '82%',
                icon: Icons.auto_graph_rounded,
                color: AppColors.accentGreen,
                subtitle: 'All children',
              ),
              DashboardSummaryCard(
                title: 'At Risk',
                value: '2',
                icon: Icons.warning_rounded,
                color: AppColors.accentPink,
                subtitle: 'Needs attention',
              ),
            ],
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          _TabRow(
            currentIndex: _tabIndex,
            onChanged: (index) => setState(() => _tabIndex = index),
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          if (_tabIndex == 0) ...[
            SectionHeader(title: 'Assigned Children'),
            ...children.map(
              (child) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: TherapistChildCard(
                  child: child,
                  progress: MockData.progressSummary.overall,
                  status: 'Active plan',
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.childProgressDetail,
                      arguments: ChildDetailArgs(child: child),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: AppSizes.sectionSpacing),
            SectionHeader(title: 'Progress Alerts'),
            const AlertCard(
              title: 'Sentence clarity',
              message: 'Two children need extra sentence drills this week.',
              icon: Icons.warning_rounded,
            ),
            const SizedBox(height: AppSizes.sectionSpacing),
            SectionHeader(title: 'Recent Recordings'),
            ...recordings.take(2).map(
              (recording) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: RecordingTile(recording: recording, showReviewLabel: true),
              ),
            ),
          ],
          if (_tabIndex == 1) ...[
            SectionHeader(title: 'Recordings to Review'),
            ...recordings.map(
              (recording) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: RecordingTile(recording: recording, showReviewLabel: true),
              ),
            ),
          ],
          if (_tabIndex == 2) ...[
            SectionHeader(title: 'Recommendations'),
            const AlertCard(
              title: 'Children Needing Attention',
              message: 'Focus on Tamil pronunciation and sentence pacing.',
              icon: Icons.lightbulb_rounded,
              color: AppColors.secondary,
            ),
            const SizedBox(height: AppSizes.sectionSpacing),
            ...attentionChildren.map(
              (child) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: TherapistChildCard(
                  child: child,
                  progress: MockData.progressSummary.tamil,
                  status: 'Needs extra practice',
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.childProgressDetail,
                      arguments: ChildDetailArgs(child: child),
                    );
                  },
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _TabRow extends StatelessWidget {
  const _TabRow({
    required this.currentIndex,
    required this.onChanged,
  });

  final int currentIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final tabs = const ['Overview', 'Recordings', 'Recommendations'];

    return Row(
      children: List.generate(
        tabs.length,
        (index) => Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: index == tabs.length - 1 ? 0 : 8),
            child: ChoiceChip(
              label: Text(tabs[index]),
              selected: currentIndex == index,
              onSelected: (_) => onChanged(index),
              selectedColor: AppColors.primary.withOpacity(0.2),
              labelStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
