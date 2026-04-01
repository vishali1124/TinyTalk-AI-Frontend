import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/app_bottom_nav.dart';
import '../../../core/widgets/illustration_placeholder.dart';
import '../../../core/widgets/big_action_button.dart';
import '../../../core/widgets/progress_card.dart';
import '../../../core/widgets/rounded_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../data/mock/mock_data.dart';

class KidHomeScreen extends StatefulWidget {
  const KidHomeScreen({super.key});

  @override
  State<KidHomeScreen> createState() => _KidHomeScreenState();
}

class _KidHomeScreenState extends State<KidHomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final child = MockData.children.first;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Hi ${child.name}!'),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.play_circle_fill_rounded), label: 'Practice'),
          BottomNavigationBarItem(icon: Icon(Icons.emoji_events_rounded), label: 'Rewards'),
          BottomNavigationBarItem(icon: Icon(Icons.mic_rounded), label: 'Voice'),
        ],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            _KidHomeTab(childName: child.name),
            _KidPracticeTab(),
            _KidRewardsTab(),
            _KidVoiceTab(),
          ],
        ),
      ),
    );
  }
}

class _KidHomeTab extends StatelessWidget {
  const _KidHomeTab({required this.childName});

  final String childName;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSizes.pagePadding),
      children: [
        Text(
          'Ready to speak today, $childName?',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        const SizedBox(height: 12),
        const IllustrationPlaceholder(
          label: 'Let\'s practice!',
          icon: Icons.auto_awesome_rounded,
          height: 160,
        ),
        const SizedBox(height: 16),
        BigActionButton(
          label: 'Start Practice',
          subtitle: 'Warm up with fun words',
          icon: Icons.play_arrow_rounded,
          color: AppColors.primary,
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.languageSelect);
          },
        ),
        const SizedBox(height: 12),
        ProgressCard(
          title: 'Today\'s Progress',
          value: 0.52,
          color: AppColors.accentGreen,
          subtitle: 'You completed 6 activities',
        ),
        const SizedBox(height: 16),
        RoundedCard(
          child: Row(
            children: [
              const Icon(Icons.star_rounded, color: AppColors.secondary, size: 32),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  MockData.motivationalLines.first,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}

class _KidPracticeTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSizes.pagePadding),
      children: [
        Text(
          'Choose a practice activity',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        const SizedBox(height: 12),
        BigActionButton(
          label: 'Choose Language',
          subtitle: 'English or Tamil practice',
          icon: Icons.language_rounded,
          color: AppColors.accentPurple,
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.languageSelect);
          },
        ),
        const SizedBox(height: 16),
        SectionHeader(title: 'Continue'),
        ...MockData.practiceItems.take(3).map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: RoundedCard(
              child: Row(
                children: [
                  Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                      color: AppColors.accentPurple.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.volume_up_rounded, color: AppColors.accentPurple),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      item.text,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _KidRewardsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSizes.pagePadding),
      children: [
        Text(
          'Your Rewards',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        const SizedBox(height: 12),
        RoundedCard(
          child: Column(
            children: [
              const IllustrationPlaceholder(
                label: 'Star Badge',
                icon: Icons.emoji_events_rounded,
                height: 120,
              ),
              const SizedBox(height: 12),
              Text(
                'You earned 3 new badges this week!',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _KidVoiceTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSizes.pagePadding),
      children: [
        Text(
          'Voice Playground',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        const SizedBox(height: 12),
        RoundedCard(
          child: Column(
            children: [
              Container(
                height: 96,
                width: 96,
                decoration: BoxDecoration(
                  color: AppColors.accentGreen.withOpacity(0.25),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.mic_rounded, size: 48, color: AppColors.accentGreen),
              ),
              const SizedBox(height: 12),
              Text(
                'Tap to try a fun voice check!',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SectionHeader(title: 'Recent recordings'),
        ...MockData.recordings.map(
          (recording) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: RoundedCard(
              child: Row(
                children: [
                  const Icon(Icons.play_circle_fill_rounded, color: AppColors.primary, size: 36),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      recording.expectedText,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ),
                  Text('${(recording.score * 100).round()}%'),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
