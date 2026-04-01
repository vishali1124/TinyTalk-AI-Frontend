import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tiny_talk_ai/core/theme/theme.dart';

import 'package:tiny_talk_ai/data/mock/mock_data.dart';
import 'package:tiny_talk_ai/data/models/navigation_args.dart';

import 'package:tiny_talk_ai/features/auth/screens/splash_screen.dart';
import 'package:tiny_talk_ai/features/auth/screens/role_selection_screen.dart';
import 'package:tiny_talk_ai/features/auth/screens/parent_login_screen.dart';
import 'package:tiny_talk_ai/features/auth/screens/parent_register_screen.dart';
import 'package:tiny_talk_ai/features/parent/screens/parent_dashboard_screen.dart';
import 'package:tiny_talk_ai/features/parent/screens/add_child_screen.dart';
import 'package:tiny_talk_ai/features/parent/screens/child_selection_screen.dart';
import 'package:tiny_talk_ai/features/child/screens/kid_home_screen.dart';
import 'package:tiny_talk_ai/features/child/screens/language_selection_screen.dart';
import 'package:tiny_talk_ai/features/child/screens/practice_type_screen.dart';
import 'package:tiny_talk_ai/features/practice/screens/practice_list_screen.dart';
import 'package:tiny_talk_ai/features/practice/screens/speech_practice_screen.dart';
import 'package:tiny_talk_ai/features/practice/screens/result_screen.dart';
import 'package:tiny_talk_ai/features/progress/screens/progress_screen.dart';
import 'package:tiny_talk_ai/features/progress/screens/recording_history_screen.dart';
import 'package:tiny_talk_ai/features/auth/screens/therapist_login_screen.dart';
import 'package:tiny_talk_ai/features/therapist/screens/therapist_dashboard_screen.dart';
import 'package:tiny_talk_ai/features/therapist/screens/child_progress_detail_screen.dart';
import 'package:tiny_talk_ai/features/therapist/screens/therapist_profile_screen.dart';
import 'package:tiny_talk_ai/features/parent/screens/parent_profile_screen.dart';

Future<void> pumpScreen(WidgetTester tester, Widget child) async {
  final binding = tester.binding;
  binding.window.devicePixelRatioTestValue = 2.0;
  binding.window.physicalSizeTestValue = const Size(780, 1688);
  addTearDown(() {
    binding.window.clearPhysicalSizeTestValue();
    binding.window.clearDevicePixelRatioTestValue();
  });

  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.lightTheme(),
      home: child,
    ),
  );
  await tester.runAsync(() => GoogleFonts.pendingFonts());
  await tester.pump(const Duration(milliseconds: 500));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  final practiceItem = MockData.practiceItems.first;

  testWidgets('01 Splash Screen', (tester) async {
    await pumpScreen(tester, const SplashScreen());
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/01_splash.png'));
  });

  testWidgets('02 Role Selection Screen', (tester) async {
    await pumpScreen(tester, const RoleSelectionScreen());
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/02_role_selection.png'));
  });

  testWidgets('03 Parent Login Screen', (tester) async {
    await pumpScreen(tester, const ParentLoginScreen());
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/03_parent_login.png'));
  });

  testWidgets('04 Parent Register Screen', (tester) async {
    await pumpScreen(tester, const ParentRegisterScreen());
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/04_parent_register.png'));
  });

  testWidgets('05 Parent Dashboard Screen', (tester) async {
    await pumpScreen(tester, const ParentDashboardScreen());
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/05_parent_dashboard.png'));
  });

  testWidgets('06 Add Child Screen', (tester) async {
    await pumpScreen(tester, const AddChildScreen());
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/06_add_child.png'));
  });

  testWidgets('07 Child Selection Screen', (tester) async {
    await pumpScreen(tester, const ChildSelectionScreen());
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/07_child_selection.png'));
  });

  testWidgets('08 Kid Home Screen', (tester) async {
    await pumpScreen(tester, const KidHomeScreen());
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/08_kid_home.png'));
  });

  testWidgets('09 Language Selection Screen', (tester) async {
    await pumpScreen(tester, const LanguageSelectionScreen());
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/09_language_selection.png'));
  });

  testWidgets('10 Practice Type Screen', (tester) async {
    await pumpScreen(tester, const PracticeTypeScreen());
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/10_practice_type.png'));
  });

  testWidgets('11 Practice List Screen', (tester) async {
    await pumpScreen(
      tester,
      PracticeListScreen(
        args: PracticeListArgs(
          language: practiceItem.language,
          type: practiceItem.type,
        ),
      ),
    );
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/11_practice_list.png'));
  });

  testWidgets('12 Speech Practice Screen', (tester) async {
    await pumpScreen(
      tester,
      SpeechPracticeScreen(args: SpeechPracticeArgs(item: practiceItem)),
    );
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/12_speech_practice.png'));
  });

  testWidgets('13 Result Screen', (tester) async {
    await pumpScreen(
      tester,
      ResultScreen(
        args: ResultArgs(
          item: practiceItem,
          recognizedText: practiceItem.text,
          score: 0.86,
        ),
      ),
    );
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/13_result.png'));
  });

  testWidgets('14 Progress Screen', (tester) async {
    await pumpScreen(tester, const ProgressScreen());
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/14_progress.png'));
  });

  testWidgets('15 Recording History Screen', (tester) async {
    await pumpScreen(tester, const RecordingHistoryScreen());
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/15_recording_history.png'));
  });

  testWidgets('16 Therapist Login Screen', (tester) async {
    await pumpScreen(tester, const TherapistLoginScreen());
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/16_therapist_login.png'));
  });

  testWidgets('17 Therapist Dashboard Screen', (tester) async {
    await pumpScreen(tester, const TherapistDashboardScreen());
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/17_therapist_dashboard.png'));
  });

  testWidgets('18 Child Progress Detail Screen', (tester) async {
    await pumpScreen(
      tester,
      ChildProgressDetailScreen(
        args: ChildDetailArgs(child: MockData.children.first),
      ),
    );
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/18_child_progress_detail.png'));
  });

  testWidgets('19 Parent Profile Screen', (tester) async {
    await pumpScreen(tester, const ParentProfileScreen());
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/19_profile.png'));
  });

  testWidgets('20 Therapist Profile Screen', (tester) async {
    await pumpScreen(tester, const TherapistProfileScreen());
    await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/20_therapist_profile.png'));
  });
}
