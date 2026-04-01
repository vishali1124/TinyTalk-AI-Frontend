import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_formatters.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/rounded_card.dart';
import '../../../data/models/app_enums.dart';
import '../../../data/models/recording_item.dart';

class RecordingTile extends StatelessWidget {
  const RecordingTile({
    super.key,
    required this.recording,
    this.showReviewLabel = false,
  });

  final RecordingItem recording;
  final bool showReviewLabel;

  Color get _scoreColor {
    if (recording.score >= 0.85) return AppColors.accentGreen;
    if (recording.score >= 0.7) return AppColors.secondary;
    return AppColors.accentPink;
  }

  @override
  Widget build(BuildContext context) {
    return RoundedCard(
      padding: const EdgeInsets.all(AppSizes.cardPadding),
      child: Row(
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.play_arrow_rounded, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  recording.expectedText,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${recording.language.label} • ${AppFormatters.shortDate(recording.date)}',
                ),
                Text('Heard: ${recording.recognizedText}'),
                Text('Duration: ${AppFormatters.duration(recording.durationSeconds)}'),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: _scoreColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              '${(recording.score * 100).round()}%',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: _scoreColor,
                  ),
            ),
          ),
          if (showReviewLabel) ...[
            const SizedBox(height: 6),
            Text(
              'Review',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textMuted,
                  ),
            ),
          ],
        ],
      ),
    );
  }
}
