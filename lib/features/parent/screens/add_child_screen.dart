import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/big_action_button.dart';
import '../../parent/widgets/parent_bottom_nav.dart';

class AddChildScreen extends StatelessWidget {
  const AddChildScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: const Text('Add Child'),
      ),
      bottomNavigationBar: const ParentBottomNav(currentIndex: 1),
      child: ListView(
        children: [
          Text(
            'Tell us about your child so we can personalize practice.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          const AppTextField(
            label: 'Child Name',
            hint: 'Maya',
            icon: Icons.child_care_rounded,
          ),
          const SizedBox(height: 16),
          const AppTextField(
            label: 'Age',
            hint: '6',
            icon: Icons.cake_rounded,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          const AppTextField(
            label: 'Preferred Language',
            hint: 'English, Tamil',
            icon: Icons.language_rounded,
          ),
          const SizedBox(height: 16),
          const AppTextField(
            label: 'Level',
            hint: 'Level 1',
            icon: Icons.school_rounded,
          ),
          const SizedBox(height: 24),
          BigActionButton(
            label: 'Save Child',
            subtitle: 'Create a personalized plan',
            icon: Icons.check_circle_rounded,
            onPressed: () {
              Navigator.pushReplacementNamed(context, AppRoutes.childSelection);
            },
          ),
        ],
      ),
    );
  }
}
