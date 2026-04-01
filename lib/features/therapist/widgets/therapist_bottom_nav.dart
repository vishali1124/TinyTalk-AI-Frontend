import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../core/widgets/app_bottom_nav.dart';

class TherapistBottomNav extends StatelessWidget {
  const TherapistBottomNav({super.key, required this.currentIndex});

  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return AppBottomNav(
      currentIndex: currentIndex,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard_rounded),
          label: 'Dashboard',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.people_alt_rounded),
          label: 'Children',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.assignment_rounded),
          label: 'Reports',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_rounded),
          label: 'Profile',
        ),
      ],
      onTap: (index) {
        switch (index) {
          case 0:
            Navigator.pushReplacementNamed(context, AppRoutes.therapistHome);
            break;
          case 1:
            Navigator.pushReplacementNamed(context, AppRoutes.therapistChildren);
            break;
          case 2:
            Navigator.pushReplacementNamed(context, AppRoutes.therapistReports);
            break;
          case 3:
            Navigator.pushReplacementNamed(context, AppRoutes.therapistProfile);
            break;
        }
      },
    );
  }
}
