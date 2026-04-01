import 'package:flutter/material.dart';

import '../../data/models/app_enums.dart';
import '../theme/app_sizes.dart';
import 'rounded_card.dart';

class LanguageCard extends StatelessWidget {
  const LanguageCard({
    super.key,
    required this.language,
    required this.color,
    required this.onTap,
  });

  final Language language;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return RoundedCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSizes.cardPadding),
      child: Row(
        children: [
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(Icons.language_rounded, color: color, size: 30),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              language.label,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
          ),
          const Icon(Icons.chevron_right_rounded),
        ],
      ),
    );
  }
}
