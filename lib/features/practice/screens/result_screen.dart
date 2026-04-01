import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/rounded_card.dart';
import '../../../core/widgets/secondary_button.dart';
import '../../../data/models/navigation_args.dart';
import '../widgets/result_badge.dart';
import '../widgets/score_card.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.args});

  final ResultArgs args;

  String _feedbackMessage(double score) {
    if (score >= 0.9) return 'Fantastic clarity! You sounded awesome.';
    if (score >= 0.75) return 'Great effort! Let\'s try one more.';
    return 'Nice try! Every practice makes you better.';
  }

  @override
  Widget build(BuildContext context) {
    final feedback = _feedbackMessage(args.score);

    return AppScaffold(
      appBar: AppBar(
        title: const Text('Result'),
      ),
      child: ListView(
        children: [
          ResultBadge(score: args.score),
          const SizedBox(height: AppSizes.sectionSpacing),
          ScoreCard(score: args.score, message: feedback),
          const SizedBox(height: AppSizes.sectionSpacing),
          RoundedCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Expected Text',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 6),
                Text(args.item.text),
                const SizedBox(height: 12),
                Text(
                  'Recognized Text',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 6),
                Text(args.recognizedText),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          RoundedCard(
            color: AppColors.accentGreen.withOpacity(0.15),
            child: Row(
              children: [
                const Icon(Icons.check_circle_rounded, color: AppColors.accentGreen),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Progress saved to your profile.',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          PrimaryButton(
            label: 'Next Activity',
            icon: Icons.arrow_forward_rounded,
            onPressed: () {
              Navigator.pushReplacementNamed(context, AppRoutes.practiceList);
            },
          ),
          const SizedBox(height: 12),
          SecondaryButton(
            label: 'Retry',
            icon: Icons.replay_rounded,
            onPressed: () {
              Navigator.pushReplacementNamed(
                context,
                AppRoutes.speechPractice,
                arguments: SpeechPracticeArgs(item: args.item),
              );
            },
          ),
        ],
      ),
    );
  }
}
