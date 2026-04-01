import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/secondary_button.dart';

class ParentRegisterScreen extends StatelessWidget {
  const ParentRegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: const Text('Create Parent Account'),
      ),
      child: ListView(
        children: [
          Text(
            'Create your account to add your child and begin practice.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          const AppTextField(
            label: 'Full Name',
            hint: 'Your name',
            icon: Icons.person_rounded,
          ),
          const SizedBox(height: 16),
          const AppTextField(
            label: 'Email',
            hint: 'you@example.com',
            icon: Icons.email_rounded,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          const AppTextField(
            label: 'Password',
            hint: 'Create a password',
            icon: Icons.lock_rounded,
            obscureText: true,
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            label: 'Create Account',
            onPressed: () {
              Navigator.pushReplacementNamed(context, AppRoutes.addChild);
            },
          ),
          const SizedBox(height: 12),
          SecondaryButton(
            label: 'Back to Login',
            onPressed: () {
              Navigator.pushReplacementNamed(context, AppRoutes.parentLogin);
            },
          ),
        ],
      ),
    );
  }
}
