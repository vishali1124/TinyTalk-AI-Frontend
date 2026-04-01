import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/child_card.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../data/mock/mock_data.dart';
import '../../../data/models/navigation_args.dart';
import '../../parent/widgets/parent_bottom_nav.dart';
import '../../therapist/widgets/therapist_bottom_nav.dart';

class ChildSelectionScreen extends StatelessWidget {
  const ChildSelectionScreen({super.key, this.isTherapist = false});

  final bool isTherapist;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: Text(isTherapist ? 'Assigned Children' : 'Select Child'),
      ),
      bottomNavigationBar: isTherapist
          ? const TherapistBottomNav(currentIndex: 1)
          : const ParentBottomNav(currentIndex: 1),
      child: ListView(
        children: [
          Text(
            isTherapist
                ? 'Choose a child to view progress and recordings.'
                : 'Pick who is ready to practice today.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          ...MockData.children.map(
            (child) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ChildCard(
                child: child,
                onTap: () {
                  if (isTherapist) {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.childProgressDetail,
                      arguments: ChildDetailArgs(child: child),
                    );
                  } else {
                    Navigator.pushNamed(context, AppRoutes.kidHome);
                  }
                },
              ),
            ),
          ),
          if (!isTherapist) ...[
            const SizedBox(height: 8),
            PrimaryButton(
              label: 'Add Another Child',
              icon: Icons.add_rounded,
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.addChild);
              },
            ),
          ]
        ],
      ),
    );
  }
}
