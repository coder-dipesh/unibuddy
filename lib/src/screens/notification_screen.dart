import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:unibuddy/src/icons/app_svg_icon.dart';
import 'package:unibuddy/src/theme/app_tokens.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  Widget _buildNotificationItem({
    required IconData icon,
    required String title,
    required String description,
    required String time,
    bool isUnread = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon circle
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white10,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),

          // Text content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    if (isUnread)
                      Container(
                        margin: const EdgeInsets.only(left: 6),
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.danger,
                          shape: BoxShape.circle,
                        ),
                      ),
                    const SizedBox(width: 4),
                    const Icon(
                      CupertinoIcons.right_chevron,
                      color: Colors.white38,
                      size: 16,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  time,
                  style: const TextStyle(color: Colors.white38, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.bg,
      navigationBar: CupertinoNavigationBar(
        middle: Text('Notification'),
        backgroundColor: AppColors.bg,
        border: null,
        trailing: AppSvgIcon('assets/icons/setting.svg', color: AppColors.text),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {
            Navigator.pop(context);
          },
          minimumSize: Size(24, 24),
          child: AppSvgIcon(
            'assets/icons/arrow-left.svg',
            size: 24,
            color: AppColors.text,
          ),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: ListView(
            children: [
              const SizedBox(height: 12),

              _buildNotificationItem(
                icon: CupertinoIcons.shield_lefthalf_fill,
                title: "Account Security Alert 🔒",
                description:
                    "We've noticed some unusual activity on your account. Please review your recent logins and update your password if necessary.",
                time: "09:41 AM",
                isUnread: true,
              ),
              _buildNotificationItem(
                icon: CupertinoIcons.info_circle,
                title: "System Update Available 🌐",
                description:
                    "A new system update is ready for installation. It includes performance improvements and bug fixes.",
                time: "08:46 AM",
                isUnread: true,
              ),

              const SizedBox(height: 18),
              const Text(
                "Yesterday",
                style: TextStyle(color: Colors.white38, fontSize: 13),
              ),
              const SizedBox(height: 10),

              _buildNotificationItem(
                icon: CupertinoIcons.lock,
                title: "Password Reset Successful ✅",
                description:
                    "Your password has been successfully reset. If you didn't request this change, please contact support immediately.",
                time: "20:30 PM",
              ),
              _buildNotificationItem(
                icon: CupertinoIcons.star,
                title: "Exciting New Feature 🆕",
                description:
                    "We've just launched a new feature that will enhance your user experience. Check it out now!",
                time: "16:29 PM",
              ),
              _buildNotificationItem(
                icon: CupertinoIcons.calendar,
                title: "Event Reminder 📅",
                description:
                    "Don't forget about the team-building event tomorrow at 3 PM. We can't wait to see you there!",
                time: "10:54 AM",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
