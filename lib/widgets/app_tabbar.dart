import 'package:flutter/material.dart';
import '../icons/app_icons.dart';

class AppTabBar extends StatelessWidget {
  final int index;
  final ValueChanged<int> onChanged;
  const AppTabBar({super.key, required this.index, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: index,
      onDestinationSelected: onChanged,
      destinations: const [
        NavigationDestination(icon: Icon(AppIcons.home), label: 'Home'),
        NavigationDestination(icon: Icon(AppIcons.book), label: 'Lessons'),
        NavigationDestination(icon: Icon(AppIcons.timer), label: 'Timer'),
        NavigationDestination(icon: Icon(AppIcons.person), label: 'Profile'),
      ],
    );
  }
}
