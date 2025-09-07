import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:unibuddy/src/icons/app_svg_icon.dart';
import 'package:unibuddy/src/screens/manage_project_screen.dart';
import 'package:unibuddy/src/screens/pomorodo_screen.dart';
import 'package:unibuddy/src/theme/app_tokens.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen>
    with SingleTickerProviderStateMixin {
  int _selectedTab = 1; // 0 = Active, 1 = Completed
  bool _isMenuOpen = false;

  final List<Map<String, dynamic>> _tasks = [
    {
      'icon': Icons.near_me,
      'color': Colors.redAccent,
      'title': 'Designing Brand Logos',
      'sessions': '4 / 6',
      'duration': '100 / 150 mins',
    },
    {
      'icon': Icons.circle,
      'color': Colors.blue,
      'title': 'Market Research Analysis',
      'sessions': '6 / 6',
      'duration': '150 / 150 mins',
    },
    {
      'icon': Icons.groups,
      'color': Colors.green,
      'title': 'Develop Timer App',
      'sessions': '2 / 6',
      'duration': '10 / 150 mins',
    },
    {
      'icon': Icons.near_me,
      'color': Colors.redAccent,
      'title': 'Prepare for Exams',
      'sessions': '0 / 6',
      'duration': '23 / 150 mins',
    },
    {
      'icon': Icons.edit,
      'color': Colors.orange,
      'title': 'Write Script for Video',
      'sessions': '4 / 8',
      'duration': '102 / 220 mins',
    },
    {
      'icon': Icons.copy,
      'color': AppColors.danger,
      'title': 'Photography Project',
      'sessions': '4 / 8',
      'duration': '102 / 220 mins',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF121212),
      navigationBar: CupertinoNavigationBar(
        backgroundColor: const Color(0xFF121212),
        border: null,
        middle: const Text('Tasks'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () => setState(() => _isMenuOpen = !_isMenuOpen),
              behavior: HitTestBehavior.opaque,
              child: const AppSvgIcon(
                'assets/icons/search-normal.svg',
                color: Colors.white,
                size: 24,
              ),
            ),

            const SizedBox(width: 16),
            GestureDetector(
              onTap: () => setState(() => _isMenuOpen = !_isMenuOpen),
              behavior: HitTestBehavior.opaque,
              child: const Icon(
                CupertinoIcons.ellipsis_vertical,
                color: Colors.white,
                size: 24,
              ),
            ),
          ],
        ),
      ),
      child: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      _buildTabButton('Active', 0, AppColors.primary),
                      const SizedBox(width: 12),
                      _buildTabButton('Completed', 1, AppColors.primary),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 100),
                    itemCount: _tasks.length,
                    itemBuilder: (context, index) {
                      final task = _tasks[index];
                      return Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceAlt,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: task['color'],
                              ),
                              child: Icon(
                                task['icon'],
                                color: AppColors.text,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    task['title'],
                                    style: const TextStyle(
                                      color: AppColors.text,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      const Icon(
                                        CupertinoIcons.time,
                                        size: 14,
                                        color: AppColors.textMuted,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        '${task['sessions']}   ${task['duration']}',
                                        style: const TextStyle(
                                          color: AppColors.textMuted,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PomodoroScreen(
                                      taskTitle: task['title'],
                                    ),
                                  ),
                                );
                              },
                              child: Icon(
                                CupertinoIcons.play_circle_fill,
                                color: AppColors.textMuted,
                                size: 30,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            if (_isMenuOpen) ...[
              Positioned.fill(
                child: GestureDetector(
                  onTap: () => setState(() => _isMenuOpen = false),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(color: Colors.black.withOpacity(0.2)),
                  ),
                ),
              ),
              Positioned(
                top: 20,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _PopupMenuItem(
                        onTap: () {
                          Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (context) =>
                                  const ManageProjectsScreen(), // create this next
                            ),
                          );
                        },
                        icon: AppSvgIcon(
                          'assets/icons/project.svg',
                          color: AppColors.text,
                        ),
                        label: 'Manage Project',
                      ),
                      SizedBox(height: 12),
                      _PopupMenuItem(
                        icon: AppSvgIcon(
                          'assets/icons/tag.svg',
                          color: AppColors.text,
                        ),
                        label: 'Manage Tag',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTabButton(String label, int tabIndex, Color bgColor) {
    final bool isSelected = _selectedTab == tabIndex;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTab = tabIndex;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? bgColor : const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white70,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _PopupMenuItem extends StatelessWidget {
  final Widget icon;
  final String label;
  final VoidCallback? onTap; // NEW

  const _PopupMenuItem({
    required this.icon,
    required this.label,
    this.onTap, // NEW
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, // NEW
      child: Row(
        children: [
          icon,
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.text,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
