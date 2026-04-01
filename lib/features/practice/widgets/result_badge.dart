import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/rounded_card.dart';

class ResultBadge extends StatelessWidget {
  const ResultBadge({
    super.key,
    required this.score,
  });

  final double score;

  @override
  Widget build(BuildContext context) {
    final stars = (score * 5).round().clamp(1, 5);
    return RoundedCard(
      padding: const EdgeInsets.all(AppSizes.cardPadding),
      child: Column(
        children: [
          Container(
            height: 90,
            width: 90,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  AppColors.secondary.withOpacity(0.9),
                  AppColors.accentPink.withOpacity(0.7),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Icon(Icons.emoji_events_rounded, color: Colors.white, size: 44),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              5,
              (index) => Icon(
                Icons.star_rounded,
                color: index < stars ? AppColors.secondary : AppColors.divider,
                size: 30,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Shiny Star Badge',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
        ],
      ),
    );
  }
}
