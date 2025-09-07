// lib/src/screens/root_nav.dart
import 'package:flutter/cupertino.dart';
import 'package:unibuddy/src/screens/calendar_screen.dart' hide Task;
import 'package:unibuddy/src/screens/profile_screen.dart';
import 'package:unibuddy/src/screens/report_screen.dart';
import 'package:unibuddy/src/screens/task_screen.dart';
import '../theme/app_tokens.dart';
import '../icons/app_svg_icon.dart';

import 'home_screen.dart';

class RootNav extends StatefulWidget {
  const RootNav({super.key});

  @override
  State<RootNav> createState() => _RootNavState();
}

class _RootNavState extends State<RootNav> {
  late final CupertinoTabController _controller;

  int get currentIndex => _controller.index;

  List<Widget> get _pages => const [
    HomeScreen(),
    TasksScreen(),
    CalendarScreen(),
    ReportScreen(),
    ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _controller = CupertinoTabController(initialIndex: 0);
    _controller.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      controller: _controller,
      backgroundColor: CupertinoTheme.of(context).scaffoldBackgroundColor,
      tabBar: CupertinoTabBar(
        backgroundColor: AppColors.surface.withOpacity(.88),
        border: Border(
          top: BorderSide(
            color: AppColors.outline.withOpacity(.65),
            width: 0.6,
          ),
        ),
        activeColor: CupertinoColors.activeBlue,
        inactiveColor: AppColors.textMuted,
        iconSize: 26,
        height: 56,
        items: [
          BottomNavigationBarItem(
            icon: currentIndex == 0
                ? const AppSvgIcon('assets/icons/home-filled.svg')
                : const AppSvgIcon('assets/icons/home.svg'),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: currentIndex == 1
                ? const AppSvgIcon('assets/icons/task-filled.svg')
                : const AppSvgIcon('assets/icons/task.svg'),
            label: 'Tasks',
          ),
          BottomNavigationBarItem(
            icon: currentIndex == 2
                ? const AppSvgIcon('assets/icons/calendar-filled.svg')
                : const AppSvgIcon('assets/icons/calendar.svg'),
            label: 'Calendar',
          ),
          BottomNavigationBarItem(
            icon: currentIndex == 3
                ? const AppSvgIcon('assets/icons/report-filled.svg')
                : const AppSvgIcon('assets/icons/report.svg'),
            label: 'Report',
          ),
          BottomNavigationBarItem(
            icon: currentIndex == 4
                ? const AppSvgIcon('assets/icons/profile-filled.svg')
                : const AppSvgIcon('assets/icons/profile.svg'),
            label: 'Profile',
          ),
        ],
        onTap: (i) => _controller.index = i,
      ),
      tabBuilder: (context, index) {
        return CupertinoTabView(
          builder: (context) {
            return DefaultTextStyle(
              style: const TextStyle(
                inherit: false,
                fontSize: 16,
                color: CupertinoColors.label,
              ),
              child: _pages[index],
            );
          },
        );
      },
    );
  }
}
