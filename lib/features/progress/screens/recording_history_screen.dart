import 'package:flutter/material.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/section_header.dart';
import '../../../data/mock/mock_data.dart';
import '../../parent/screens/child_selection_screen.dart';
import '../../parent/widgets/parent_bottom_nav.dart';
import '../widgets/current_child_card.dart';
import '../widgets/recording_tile.dart';

class RecordingHistoryScreen extends StatelessWidget {
  const RecordingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: const Text('Recording History'),
      ),
      bottomNavigationBar: const ParentBottomNav(currentIndex: 3),
      child: ListView(
        children: [
          Text(
            'Review past speech attempts.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          CurrentChildCard(
            child: MockData.children.first,
            onChange: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ChildSelectionScreen()),
              );
            },
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          SectionHeader(title: 'All Recordings'),
          ...MockData.recordings.map(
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
