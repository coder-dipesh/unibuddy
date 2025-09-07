// 🔧 Example of final fixed CupertinoNavigationBar with proper TextStyle

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ManageProjectsScreen extends StatelessWidget {
  const ManageProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF121212),
      navigationBar: CupertinoNavigationBar(
        backgroundColor: const Color(0xFF121212),
        border: null,
        middle: const DefaultTextStyle(
          style: TextStyle(
            inherit: true,
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
          child: Text('Manage Projects'),
        ),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildProjectItem('Pomodoro App', Colors.redAccent),
            _buildProjectItem('AI Chatbot', Colors.blue),
            _buildProjectItem('Week 3 Tutorial', Colors.green),
            _buildProjectItem('Chatting App', Colors.orange),
            _buildProjectItem('Music Website', Colors.brown),
            _buildProjectItem('AI Generator App', Colors.pinkAccent),
            _buildProjectItem('Nature Project', Colors.blue),
            _buildProjectItem('Workout Program', Colors.green),
            _buildProjectItem('Fitness Tracker App', Colors.red),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectItem(String title, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(shape: BoxShape.circle, color: color),
            child: const Icon(
              CupertinoIcons.briefcase,
              size: 20,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const Icon(
            CupertinoIcons.ellipsis_vertical,
            color: Colors.white70,
            size: 20,
          ),
        ],
      ),
    );
  }
}
