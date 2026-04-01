import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/illustration_placeholder.dart';
import '../../../core/widgets/rounded_card.dart';
import '../../../data/models/practice_item.dart';
import '../../../data/models/navigation_args.dart';

class PracticeItemCard extends StatelessWidget {
  const PracticeItemCard({
    super.key,
    required this.item,
    this.onStart,
  });

  final PracticeItem item;
  final VoidCallback? onStart;

  @override
  Widget build(BuildContext context) {
    return RoundedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IllustrationPlaceholder(
            label: item.text,
            icon: Icons.image_rounded,
            height: 120,
          ),
          const SizedBox(height: 12),
          Text(
            item.text,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Chip(
                label: Text('Level ${item.level}'),
                backgroundColor: AppColors.secondary.withOpacity(0.3),
              ),
              const Spacer(),
              SizedBox(
                height: 40,
                child: ElevatedButton.icon(
                  onPressed: onStart ??
                      () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.speechPractice,
                          arguments: SpeechPracticeArgs(item: item),
                        );
                      },
                  icon: const Icon(Icons.play_arrow_rounded, size: 20),
                  label: const Text('Start'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(0, 40),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

