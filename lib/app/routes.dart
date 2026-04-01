import 'package:flutter/material.dart';

import '../data/mock/mock_data.dart';
import '../data/models/app_enums.dart';
import '../data/models/navigation_args.dart';
import '../features/auth/screens/parent_login_screen.dart';
import '../features/auth/screens/parent_register_screen.dart';
import '../features/auth/screens/role_selection_screen.dart';
import '../features/auth/screens/splash_screen.dart';
import '../features/auth/screens/therapist_login_screen.dart';
import '../features/child/screens/kid_home_screen.dart';
import '../features/child/screens/language_selection_screen.dart';
import '../features/child/screens/practice_type_screen.dart';
import '../features/parent/screens/add_child_screen.dart';
import '../features/parent/screens/child_selection_screen.dart';
import '../features/parent/screens/parent_dashboard_screen.dart';
import '../features/parent/screens/parent_profile_screen.dart';
import '../features/practice/screens/practice_list_screen.dart';
import '../features/practice/screens/result_screen.dart';
import '../features/practice/screens/speech_practice_screen.dart';
import '../features/progress/screens/progress_screen.dart';
import '../features/progress/screens/recording_history_screen.dart';
import '../features/therapist/screens/child_progress_detail_screen.dart';
import '../features/therapist/screens/therapist_dashboard_screen.dart';
import '../features/therapist/screens/therapist_profile_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String roles = '/roles';
  static const String parentLogin = '/parent/login';
  static const String parentRegister = '/parent/register';
  static const String parentHome = '/parent/home';
  static const String addChild = '/parent/add-child';
  static const String childSelection = '/parent/children';
  static const String parentProgress = '/parent/progress';
  static const String parentRecordings = '/parent/recordings';
  static const String parentProfile = '/parent/profile';

  static const String kidHome = '/child/home';
  static const String languageSelect = '/child/language';
  static const String practiceType = '/child/practice-type';
  static const String practiceList = '/practice/list';
  static const String speechPractice = '/practice/speech';
  static const String practiceResult = '/practice/result';

  static const String therapistLogin = '/therapist/login';
  static const String therapistHome = '/therapist/home';
  static const String therapistChildren = '/therapist/children';
  static const String therapistReports = '/therapist/reports';
  static const String therapistProfile = '/therapist/profile';
  static const String childProgressDetail = '/therapist/child-detail';
}

class AppRouter {
  static Map<String, WidgetBuilder> routes = {
    AppRoutes.splash: (_) => const SplashScreen(),
    AppRoutes.roles: (_) => const RoleSelectionScreen(),
    AppRoutes.parentLogin: (_) => const ParentLoginScreen(),
    AppRoutes.parentRegister: (_) => const ParentRegisterScreen(),
    AppRoutes.parentHome: (_) => const ParentDashboardScreen(),
    AppRoutes.addChild: (_) => const AddChildScreen(),
    AppRoutes.childSelection: (_) => const ChildSelectionScreen(),
    AppRoutes.parentProgress: (_) => const ProgressScreen(),
    AppRoutes.parentRecordings: (_) => const RecordingHistoryScreen(),
    AppRoutes.parentProfile: (_) => const ParentProfileScreen(),
    AppRoutes.kidHome: (_) => const KidHomeScreen(),
    AppRoutes.languageSelect: (_) => const LanguageSelectionScreen(),
    AppRoutes.practiceType: (_) => const PracticeTypeScreen(),
    AppRoutes.therapistLogin: (_) => const TherapistLoginScreen(),
    AppRoutes.therapistHome: (_) => const TherapistDashboardScreen(),
    AppRoutes.therapistChildren: (_) => const ChildSelectionScreen(isTherapist: true),
    AppRoutes.therapistReports: (_) => const ProgressScreen(isTherapistView: true),
    AppRoutes.therapistProfile: (_) => const TherapistProfileScreen(),
  };

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.practiceList:
        final args = settings.arguments as PracticeListArgs? ??
            PracticeListArgs(
              language: MockData.children.first.focusLanguages.first,
              type: PracticeType.word,
            );
        return MaterialPageRoute(
          builder: (_) => PracticeListScreen(args: args),
        );
      case AppRoutes.speechPractice:
        final args = settings.arguments as SpeechPracticeArgs? ??
            SpeechPracticeArgs(item: MockData.practiceItems.first);
        return MaterialPageRoute(
          builder: (_) => SpeechPracticeScreen(args: args),
        );
      case AppRoutes.practiceResult:
        final args = settings.arguments as ResultArgs? ??
            ResultArgs(
              item: MockData.practiceItems.first,
              recognizedText: MockData.practiceItems.first.text,
              score: 0.86,
            );
        return MaterialPageRoute(
          builder: (_) => ResultScreen(args: args),
        );
      case AppRoutes.childProgressDetail:
        final args = settings.arguments as ChildDetailArgs? ??
            ChildDetailArgs(child: MockData.children.first);
        return MaterialPageRoute(
          builder: (_) => ChildProgressDetailScreen(args: args),
        );
      default:
        return null;
    }
  }
}
