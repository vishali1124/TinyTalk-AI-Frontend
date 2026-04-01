import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/rounded_card.dart';

class TherapistLoginScreen extends StatelessWidget {
  const TherapistLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: const Text('Therapist Login'),
      ),
      child: ListView(
        children: [
          Text(
            'Sign in to access your clinical dashboard.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 12),
          RoundedCard(
            child: Text(
              'This is a mock experience. No real patient data is stored yet.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          const AppTextField(
            label: 'Email',
            hint: 'therapist@clinic.com',
            icon: Icons.email_rounded,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          const AppTextField(
            label: 'Password',
            hint: '••••••••',
            icon: Icons.lock_rounded,
            obscureText: true,
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            label: 'Login',
            onPressed: () {
              Navigator.pushReplacementNamed(context, AppRoutes.therapistHome);
            },
          ),
        ],
      ),
    );
  }
}
