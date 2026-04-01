import 'package:flutter/material.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/rounded_card.dart';
import '../../../data/mock/mock_data.dart';
import '../../../data/models/app_enums.dart';
import '../../../data/models/navigation_args.dart';
import '../widgets/practice_item_card.dart';

class PracticeListScreen extends StatelessWidget {
  const PracticeListScreen({super.key, required this.args});

  final PracticeListArgs args;

  @override
  Widget build(BuildContext context) {
    final items = MockData.practiceBy(args.language, args.type);
    final subtitle = '${args.language.label} • ${args.type.label}s';

    return AppScaffold(
      appBar: AppBar(
        title: Text('${args.language.label} ${args.type.label}s'),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 520;
          final crossAxisCount = isWide ? 2 : 1;
          final childAspect = isWide ? 0.95 : 1.15;

          return ListView(
            children: [
              Text(
                'Pick one to practice.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 8),
              Text(
                '${items.length} activities • $subtitle',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSizes.sectionSpacing),
              if (items.isEmpty)
                RoundedCard(
                  child: Text(
                    'More activities coming soon!',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                )
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: childAspect,
                  ),
                  itemCount: items.length,
                  itemBuilder: (context, index) => PracticeItemCard(
                    item: items[index],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
