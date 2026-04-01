import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../core/widgets/app_bottom_nav.dart';

class ParentBottomNav extends StatelessWidget {
  const ParentBottomNav({super.key, required this.currentIndex});

  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return AppBottomNav(
      currentIndex: currentIndex,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.child_care_rounded),
          label: 'Children',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.auto_graph_rounded),
          label: 'Progress',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.graphic_eq_rounded),
          label: 'Recordings',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_rounded),
          label: 'Profile',
        ),
      ],
      onTap: (index) {
        switch (index) {
          case 0:
            Navigator.pushReplacementNamed(context, AppRoutes.parentHome);
            break;
          case 1:
            Navigator.pushReplacementNamed(context, AppRoutes.childSelection);
            break;
          case 2:
            Navigator.pushReplacementNamed(context, AppRoutes.parentProgress);
            break;
          case 3:
            Navigator.pushReplacementNamed(context, AppRoutes.parentRecordings);
            break;
          case 4:
            Navigator.pushReplacementNamed(context, AppRoutes.parentProfile);
            break;
        }
      },
    );
  }
}
