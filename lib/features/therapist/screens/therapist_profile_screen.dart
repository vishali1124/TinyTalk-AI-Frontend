import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/rounded_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../data/mock/mock_data.dart';
import '../widgets/therapist_bottom_nav.dart';

class TherapistProfileScreen extends StatelessWidget {
  const TherapistProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = MockData.therapistProfile;

    return AppScaffold(
      appBar: AppBar(
        title: const Text('Therapist Profile'),
      ),
      bottomNavigationBar: const TherapistBottomNav(currentIndex: 3),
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
                      const Text('Speech Therapist • Pediatric Focus'),
                    ],
                  ),
                )
              ],
            ),
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          SectionHeader(title: 'Credentials'),
          RoundedCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _ProfileRow(label: 'License', value: 'SLP-21983'),
                _ProfileRow(label: 'Clinic', value: 'Little Voices Clinic'),
                _ProfileRow(label: 'Region', value: 'Colombo'),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          SectionHeader(title: 'Availability'),
          RoundedCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _ProfileRow(label: 'Mon - Thu', value: '9:00 AM - 3:00 PM'),
                _ProfileRow(label: 'Fri', value: '9:00 AM - 1:00 PM'),
                _ProfileRow(label: 'Sat', value: 'Remote reviews only'),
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
  const _ProfileRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
