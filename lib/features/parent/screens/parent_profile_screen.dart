import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/rounded_card.dart';
import '../../../data/mock/mock_data.dart';
import '../../parent/widgets/parent_bottom_nav.dart';

class ParentProfileScreen extends StatelessWidget {
  const ParentProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = MockData.parentProfile;
    return AppScaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      bottomNavigationBar: const ParentBottomNav(currentIndex: 4),
      child: ListView(
        children: [
          RoundedCard(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: AppColors.primary.withOpacity(0.2),
                  child: Text(
                    profile.name.substring(0, 1),
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile.name,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(profile.email),
                      const SizedBox(height: 4),
                      const Text('Parent Account'),
                    ],
                  ),
                )
              ],
            ),
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          RoundedCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Account Settings',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 12),
                _ProfileRow(icon: Icons.notifications_rounded, label: 'Notifications'),
                _ProfileRow(icon: Icons.lock_rounded, label: 'Privacy & Security'),
                _ProfileRow(icon: Icons.language_rounded, label: 'Language Preferences'),
                _ProfileRow(icon: Icons.help_rounded, label: 'Help Center'),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          RoundedCard(
            color: AppColors.accentPink.withOpacity(0.15),
            child: Row(
              children: [
                const Icon(Icons.logout_rounded, color: AppColors.accentPink),
                const SizedBox(width: 12),
                Text(
                  'Sign out',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileRow extends StatelessWidget {
  const _ProfileRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, color: AppColors.textMuted),
          const SizedBox(width: 12),
          Expanded(child: Text(label)),
          const Icon(Icons.chevron_right_rounded, size: 20),
        ],
      ),
    );
  }
}
