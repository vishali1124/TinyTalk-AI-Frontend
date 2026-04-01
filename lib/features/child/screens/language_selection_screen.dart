import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/language_card.dart';
import '../../../data/models/app_enums.dart';
import '../../../data/models/navigation_args.dart';

class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: const Text('Choose Language'),
      ),
      child: ListView(
        children: [
          Text(
            'Which language should we practice today?',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          LanguageCard(
            language: Language.english,
            color: Theme.of(context).colorScheme.primary,
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.practiceType,
                arguments: const PracticeListArgs(
                  language: Language.english,
                  type: PracticeType.word,
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          LanguageCard(
            language: Language.tamil,
            color: Theme.of(context).colorScheme.tertiary,
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.practiceType,
                arguments: const PracticeListArgs(
                  language: Language.tamil,
                  type: PracticeType.word,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
