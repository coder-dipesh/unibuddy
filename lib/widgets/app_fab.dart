import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:unibuddy/src/icons/app_svg_icon.dart';
import 'package:unibuddy/src/screens/add_new_project.dart';
import 'package:unibuddy/src/screens/add_tag.dart';
import 'package:unibuddy/src/screens/add_task_screen.dart';
import 'package:unibuddy/src/theme/app_tokens.dart';

class FloatingActionMenu extends StatefulWidget {
  const FloatingActionMenu({super.key});

  @override
  State<FloatingActionMenu> createState() => _FloatingActionMenuState();
}

class _FloatingActionMenuState extends State<FloatingActionMenu>
    with SingleTickerProviderStateMixin {
  bool _isMenuOpen = false;
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  void _toggleMenu() {
    setState(() {
      _isMenuOpen = !_isMenuOpen;
      _isMenuOpen ? _controller.forward() : _controller.reverse();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildPopupItem(
    String label,
    AppSvgIcon? svgIcon,
    VoidCallback onTap,
  ) {
    return CupertinoButton(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      onPressed: () {
        _isMenuOpen = false;
        _controller.reverse();
        onTap();
        _toggleMenu();
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          svgIcon ?? const SizedBox(width: 10),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(color: CupertinoColors.white)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Blur + transparent overlay when menu is open
        if (_isMenuOpen)
          GestureDetector(
            onTap: _toggleMenu,
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
              child: Container(
                color: Colors.black.withOpacity(0.25),
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),

        // FAB and Menu
        Positioned(
          bottom: 120,
          right: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizeTransition(
                sizeFactor: _fadeAnimation,
                axisAlignment: -1.0,
                child: _isMenuOpen
                    ? Container(
                        margin: const EdgeInsets.only(bottom: 20),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(AppRadii.l),
                          border: Border.all(
                            color: AppColors.outline,
                            width: 1.7,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: AppColors.bg,
                              blurRadius: 35,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildPopupItem(
                              'Task',
                              AppSvgIcon(
                                'assets/icons/task-add.svg',
                                size: 22,
                                color: CupertinoColors.white,
                              ),
                              () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        AddTaskScreen(), // replace with your actual screen
                                  ),
                                );
                              },
                            ),

                            _buildPopupItem(
                              'Project',
                              AppSvgIcon(
                                'assets/icons/project.svg',
                                size: 22,
                                color: CupertinoColors.white,
                              ),
                              () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        AddProjectScreen(), // replace with your actual screen
                                  ),
                                );
                              },
                            ),

                            _buildPopupItem(
                              'Tags',
                              AppSvgIcon(
                                'assets/icons/tag.svg',
                                size: 22,
                                color: CupertinoColors.white,
                              ),
                              () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        AddTagScreen(), // replace with your actual screen
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
              GestureDetector(
                onTap: _toggleMenu,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [AppColors.primary, Color(0xFF2C72FF)],
                      begin: Alignment.topLeft,

                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary,
                        blurRadius: 35,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                  child: const Icon(
                    CupertinoIcons.add,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
