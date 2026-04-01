import 'package:flutter/material.dart';

import '../../data/models/child_profile.dart';
import '../theme/app_colors.dart';
import '../theme/app_sizes.dart';
import 'rounded_card.dart';

class ChildCard extends StatelessWidget {
  const ChildCard({
    super.key,
    required this.child,
    this.onTap,
    this.trailing,
    this.isCompact = false,
  });

  final ChildProfile child;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    return RoundedCard(
      onTap: onTap,
      padding: EdgeInsets.all(isCompact ? 12 : AppSizes.cardPadding),
      child: Row(
        children: [
          CircleAvatar(
            radius: isCompact ? 22 : 26,
            backgroundColor: AppColors.accentPurple.withOpacity(0.4),
            child: Text(
              child.name.substring(0, 1),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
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
          trailing ?? const Icon(Icons.chevron_right_rounded),
        ],
      ),
    );
  }
}
