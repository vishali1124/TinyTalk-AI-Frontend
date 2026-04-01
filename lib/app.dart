// TinyTalk AI app entry.
// Folder structure:
// - app/: routing and app shell
// - core/theme/: colors, spacing, typography
// - core/widgets/: reusable UI
// - data/models & data/mock: models and mock data
// - features/: feature screens and widgets
import 'package:flutter/material.dart';

import 'app/routes.dart';
import 'core/theme/theme.dart';

class TinyTalkApp extends StatelessWidget {
  const TinyTalkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TinyTalk AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      initialRoute: AppRoutes.splash,
      routes: AppRouter.routes,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
