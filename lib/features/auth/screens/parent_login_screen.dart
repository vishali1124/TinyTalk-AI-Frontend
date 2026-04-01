import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/secondary_button.dart';

class ParentLoginScreen extends StatelessWidget {
  const ParentLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: const Text('Parent Login'),
      ),
      child: ListView(
        children: [
          Text(
            'Welcome back! Let\'s continue your child\'s journey.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          const AppTextField(
            label: 'Email',
            hint: 'you@example.com',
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
              Navigator.pushReplacementNamed(context, AppRoutes.parentHome);
            },
          ),
          const SizedBox(height: 12),
          SecondaryButton(
            label: 'Create a Parent Account',
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.parentRegister);
            },
          ),
        ],
      ),
    );
  }
}
