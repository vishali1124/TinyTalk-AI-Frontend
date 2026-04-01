import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/child_card.dart';
import '../../../core/widgets/rounded_card.dart';
import '../../../data/models/child_profile.dart';

class CurrentChildCard extends StatelessWidget {
  const CurrentChildCard({
    super.key,
    required this.child,
    this.onChange,
  });

  final ChildProfile child;
  final VoidCallback? onChange;

  @override
  Widget build(BuildContext context) {
    return RoundedCard(
      padding: const EdgeInsets.all(AppSizes.cardPadding),
      child: Row(
        children: [
          Expanded(
            child: ChildCard(
              child: child,
              isCompact: true,
              trailing: const SizedBox.shrink(),
            ),
          ),
          const SizedBox(width: 8),
          TextButton.icon(
            onPressed: onChange,
            icon: const Icon(Icons.swap_horiz_rounded, color: AppColors.primary),
            label: const Text('Change'),
          ),
        ],
      ),
    );
  }
}
