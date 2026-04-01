import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/role_card.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: const Text('Choose Your Role'),
      ),
      child: ListView(
        children: [
          Text(
            'Let\'s start with who you are.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 20),
          RoleCard(
            title: 'Parent',
            subtitle: 'Track progress, manage children, and review recordings.',
            icon: Icons.favorite_rounded,
            color: AppColors.accentPink,
            onTap: () => Navigator.pushNamed(context, AppRoutes.parentLogin),
          ),
          const SizedBox(height: 16),
          RoleCard(
            title: 'Child',
            subtitle: 'Play, practice, and earn rewards.',
            icon: Icons.emoji_emotions_rounded,
            color: AppColors.accentGreen,
            onTap: () => Navigator.pushNamed(context, AppRoutes.childSelection),
          ),
          const SizedBox(height: 16),
          RoleCard(
            title: 'Therapist',
            subtitle: 'Review progress and guide therapy plans.',
            icon: Icons.fact_check_rounded,
            color: AppColors.primary,
            onTap: () => Navigator.pushNamed(context, AppRoutes.therapistLogin),
          ),
        ],
      ),
    );
  }
}
