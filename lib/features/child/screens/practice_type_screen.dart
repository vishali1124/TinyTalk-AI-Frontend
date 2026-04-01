import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/practice_type_card.dart';
import '../../../data/models/app_enums.dart';
import '../../../data/models/navigation_args.dart';

class PracticeTypeScreen extends StatelessWidget {
  const PracticeTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as PracticeListArgs?;
    final language = args?.language ?? Language.english;

    return AppScaffold(
      appBar: AppBar(
        title: const Text('Choose Practice Type'),
      ),
      child: ListView(
        children: [
          Text(
            'Pick a ${language.label} activity.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          PracticeTypeCard(
            title: 'Single Words',
            subtitle: 'Short and fun word practice',
            icon: Icons.record_voice_over_rounded,
            color: Theme.of(context).colorScheme.secondary,
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.practiceList,
                arguments: PracticeListArgs(language: language, type: PracticeType.word),
              );
            },
          ),
          const SizedBox(height: 16),
          PracticeTypeCard(
            title: 'Sentences',
            subtitle: 'Build longer speech confidence',
            icon: Icons.chat_bubble_outline_rounded,
            color: Theme.of(context).colorScheme.tertiary,
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.practiceList,
                arguments: PracticeListArgs(language: language, type: PracticeType.sentence),
              );
            },
          ),
        ],
      ),
    );
  }
}
