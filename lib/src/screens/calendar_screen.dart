import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:unibuddy/src/theme/app_tokens.dart';

// Task model
class Task {
  final String title;
  final int duration;
  final int totalDuration;
  final int sessionsDone;
  final int sessionsTotal;
  final IconData icon;
  final DateTime date;
  final Color color;

  // task color

  Task({
    required this.title,
    required this.duration,
    required this.totalDuration,
    required this.sessionsDone,
    required this.sessionsTotal,
    required this.icon,
    required this.date,
    required this.color,
  });

  String get progressText =>
      '$sessionsDone / $sessionsTotal • $duration / $totalDuration mins';
}

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  final List<Task> _tasks = [
    Task(
      title: 'Design User Interface (UI)',
      duration: 120,
      totalDuration: 180,
      sessionsDone: 3,
      sessionsTotal: 5,
      icon: Icons.design_services,
      date: DateTime.utc(2025, 12, 1),
      color: AppColors.action,
    ),
    Task(
      title: 'Create Wireframes',
      duration: 60,
      totalDuration: 120,
      sessionsDone: 2,
      sessionsTotal: 4,
      icon: Icons.crop_square,
      date: DateTime.utc(2025, 12, 2),
      color: AppColors.danger,
    ),
    Task(
      title: 'Designing Brand Logos',
      duration: 25,
      totalDuration: 150,
      sessionsDone: 4,
      sessionsTotal: 6,
      icon: Icons.brush,
      date: DateTime.utc(2025, 12, 2),
      color: AppColors.success,
    ),
    Task(
      title: 'Develop Landing Page',
      duration: 90,
      totalDuration: 120,
      sessionsDone: 3,
      sessionsTotal: 4,
      icon: Icons.web,
      date: DateTime.utc(2025, 12, 3),
      color: AppColors.primary,
    ),
    Task(
      title: 'Write Blog Post',
      duration: 45,
      totalDuration: 60,
      sessionsDone: 1,
      sessionsTotal: 2,
      icon: Icons.edit,
      date: DateTime.utc(2025, 9, 4),
      color: AppColors.action,
    ),
    Task(
      title: 'Team Meeting',
      duration: 30,
      totalDuration: 30,
      sessionsDone: 1,
      sessionsTotal: 1,
      icon: Icons.group,
      date: DateTime.utc(2025, 9, 4),
      color: AppColors.action,
    ),
    Task(
      title: 'Code Review',
      duration: 60,
      totalDuration: 90,
      sessionsDone: 2,
      sessionsTotal: 3,
      icon: Icons.code,
      date: DateTime.utc(2025, 9, 5),
      color: AppColors.action,
    ),
    Task(
      title: 'Test Application',
      duration: 50,
      totalDuration: 100,
      sessionsDone: 1,
      sessionsTotal: 2,
      icon: Icons.bug_report,
      date: DateTime.utc(2025, 9, 6),
      color: AppColors.danger,
    ),
    Task(
      title: 'Prepare Presentation',
      duration: 80,
      totalDuration: 120,
      sessionsDone: 2,
      sessionsTotal: 3,
      icon: Icons.slideshow,
      date: DateTime.utc(2025, 9, 6),
      color: AppColors.danger,
    ),
    Task(
      title: 'Update Documentation',
      duration: 40,
      totalDuration: 60,
      sessionsDone: 1,
      sessionsTotal: 2,
      icon: Icons.menu_book,
      date: DateTime.utc(2025, 9, 6),
      color: AppColors.action,
    ),
    Task(
      title: 'UI Prototype Testing',
      duration: 90,
      totalDuration: 120,
      sessionsDone: 2,
      sessionsTotal: 3,
      icon: Icons.phone_iphone,
      date: DateTime.utc(2025, 9, 6),
      color: AppColors.success,
    ),
    Task(
      title: 'Client Meeting',
      duration: 60,
      totalDuration: 60,
      sessionsDone: 1,
      sessionsTotal: 1,
      icon: Icons.meeting_room,
      date: DateTime.utc(2025, 12, 10),
      color: AppColors.action,
    ),
    Task(
      title: 'Fix Bugs',
      duration: 75,
      totalDuration: 100,
      sessionsDone: 2,
      sessionsTotal: 3,
      icon: Icons.bug_report,
      date: DateTime.utc(2025, 12, 11),
      color: AppColors.danger,
    ),
    Task(
      title: 'Implement Feature X',
      duration: 100,
      totalDuration: 150,
      sessionsDone: 3,
      sessionsTotal: 5,
      icon: Icons.build,
      date: DateTime.utc(2025, 12, 12),
      color: AppColors.success,
    ),
    Task(
      title: 'UX Research',
      duration: 60,
      totalDuration: 80,
      sessionsDone: 2,
      sessionsTotal: 2,
      icon: Icons.search,
      date: DateTime.utc(2025, 8, 13),
      color: AppColors.action,
    ),
    Task(
      title: 'Team Brainstorm',
      duration: 45,
      totalDuration: 60,
      sessionsDone: 1,
      sessionsTotal: 2,
      icon: Icons.groups,
      date: DateTime.utc(2025, 8, 14),
      color: AppColors.action,
    ),
    Task(
      title: 'Database Optimization',
      duration: 70,
      totalDuration: 100,
      sessionsDone: 2,
      sessionsTotal: 3,
      icon: Icons.storage,
      date: DateTime.utc(2025, 8, 15),
      color: AppColors.success,
    ),
    Task(
      title: 'API Integration',
      duration: 90,
      totalDuration: 120,
      sessionsDone: 3,
      sessionsTotal: 4,
      icon: Icons.link,
      date: DateTime.utc(2025, 8, 16),
      color: AppColors.action,
    ),
    Task(
      title: 'Performance Testing',
      duration: 50,
      totalDuration: 80,
      sessionsDone: 1,
      sessionsTotal: 2,
      icon: Icons.speed,
      date: DateTime.utc(2025, 8, 17),
      color: AppColors.danger,
    ),
    Task(
      title: 'Client Feedback Review',
      duration: 40,
      totalDuration: 50,
      sessionsDone: 1,
      sessionsTotal: 1,
      icon: Icons.feedback,
      date: DateTime.utc(2025, 8, 18),
      color: AppColors.action,
    ),
    Task(
      title: 'Design QA',
      duration: 60,
      totalDuration: 90,
      sessionsDone: 2,
      sessionsTotal: 3,
      icon: Icons.check_circle,
      date: DateTime.utc(2025, 8, 18),
      color: AppColors.success,
    ),
    Task(
      title: 'Marketing Material Design',
      duration: 80,
      totalDuration: 120,
      sessionsDone: 2,
      sessionsTotal: 3,
      icon: Icons.mark_email_read,
      date: DateTime.utc(2025, 8, 18),
      color: AppColors.action,
    ),
    Task(
      title: 'Prototype Presentation',
      duration: 70,
      totalDuration: 100,
      sessionsDone: 2,
      sessionsTotal: 2,
      icon: Icons.present_to_all,
      date: DateTime.utc(2025, 8, 21),
      color: AppColors.action,
    ),
    Task(
      title: 'Bug Fixing Sprint',
      duration: 60,
      totalDuration: 90,
      sessionsDone: 2,
      sessionsTotal: 3,
      icon: Icons.bug_report,
      date: DateTime.utc(2025, 8, 22),
      color: AppColors.danger,
    ),
    Task(
      title: 'User Survey',
      duration: 50,
      totalDuration: 60,
      sessionsDone: 1,
      sessionsTotal: 1,
      icon: Icons.question_answer,
      date: DateTime.utc(2025, 8, 23),
      color: AppColors.action,
    ),
    Task(
      title: 'Prepare Demo Video',
      duration: 90,
      totalDuration: 120,
      sessionsDone: 3,
      sessionsTotal: 4,
      icon: Icons.videocam,
      date: DateTime.utc(2025, 8, 24),
      color: AppColors.action,
    ),
    Task(
      title: 'Finalize UI Kit',
      duration: 60,
      totalDuration: 80,
      sessionsDone: 2,
      sessionsTotal: 2,
      icon: Icons.palette,
      date: DateTime.utc(2025, 8, 25),
      color: AppColors.action,
    ),
    Task(
      title: 'Team Retrospective',
      duration: 45,
      totalDuration: 60,
      sessionsDone: 1,
      sessionsTotal: 1,
      icon: Icons.history_edu,
      date: DateTime.utc(2025, 8, 26),
      color: AppColors.action,
    ),
    Task(
      title: 'Write Technical Docs',
      duration: 70,
      totalDuration: 100,
      sessionsDone: 2,
      sessionsTotal: 2,
      icon: Icons.menu_book,
      date: DateTime.utc(2025, 8, 27),
      color: AppColors.action,
    ),
    Task(
      title: 'Code Refactoring',
      duration: 80,
      totalDuration: 120,
      sessionsDone: 2,
      sessionsTotal: 3,
      icon: Icons.code,
      date: DateTime.utc(2025, 8, 28),
      color: AppColors.success,
    ),
    Task(
      title: 'UX Workshop',
      duration: 50,
      totalDuration: 70,
      sessionsDone: 1,
      sessionsTotal: 1,
      icon: Icons.workspace_premium,
      date: DateTime.utc(2025, 8, 29),
      color: AppColors.danger,
    ),
    Task(
      title: 'Client Review Meeting',
      duration: 60,
      totalDuration: 60,
      sessionsDone: 1,
      sessionsTotal: 1,
      icon: Icons.meeting_room,
      date: DateTime.utc(2025, 8, 30),
      color: AppColors.action,
    ),
    Task(
      title: 'Deploy Update',
      duration: 90,
      totalDuration: 120,
      sessionsDone: 3,
      sessionsTotal: 4,
      icon: Icons.cloud_upload,
      date: DateTime.utc(2025, 8, 31),
      color: AppColors.success,
    ),
    Task(
      title: 'New Year Planning',
      duration: 60,
      totalDuration: 90,
      sessionsDone: 2,
      sessionsTotal: 3,
      icon: Icons.event_note,
      date: DateTime.utc(2026, 1, 1),
      color: AppColors.action,
    ),
    Task(
      title: 'UI Brainstorming',
      duration: 70,
      totalDuration: 100,
      sessionsDone: 2,
      sessionsTotal: 2,
      icon: Icons.lightbulb,
      date: DateTime.utc(2026, 1, 2),
      color: AppColors.success,
    ),
    Task(
      title: 'Prototype Testing',
      duration: 80,
      totalDuration: 120,
      sessionsDone: 2,
      sessionsTotal: 3,
      icon: Icons.phone_iphone,
      date: DateTime.utc(2026, 1, 3),
      color: AppColors.action,
    ),
    Task(
      title: 'Feature Implementation',
      duration: 90,
      totalDuration: 150,
      sessionsDone: 3,
      sessionsTotal: 4,
      icon: Icons.build,
      date: DateTime.utc(2026, 1, 4),
      color: AppColors.success,
    ),
    Task(
      title: 'UX Survey Analysis',
      duration: 60,
      totalDuration: 80,
      sessionsDone: 1,
      sessionsTotal: 2,
      icon: Icons.analytics,
      date: DateTime.utc(2026, 1, 5),
      color: AppColors.action,
    ),
    Task(
      title: 'Marketing Strategy',
      duration: 75,
      totalDuration: 100,
      sessionsDone: 2,
      sessionsTotal: 3,
      icon: Icons.campaign,
      date: DateTime.utc(2026, 1, 6),
      color: AppColors.danger,
    ),
    Task(
      title: 'Backend Integration',
      duration: 90,
      totalDuration: 120,
      sessionsDone: 3,
      sessionsTotal: 4,
      icon: Icons.cloud,
      date: DateTime.utc(2026, 1, 7),
      color: AppColors.success,
    ),
    Task(
      title: 'Design QA',
      duration: 50,
      totalDuration: 70,
      sessionsDone: 1,
      sessionsTotal: 2,
      icon: Icons.check_circle,
      date: DateTime.utc(2026, 1, 8),
      color: AppColors.action,
    ),
    Task(
      title: 'Client Feedback Session',
      duration: 40,
      totalDuration: 60,
      sessionsDone: 1,
      sessionsTotal: 1,
      icon: Icons.feedback,
      date: DateTime.utc(2026, 1, 9),
      color: AppColors.action,
    ),
    Task(
      title: 'Feature Bug Fix',
      duration: 60,
      totalDuration: 90,
      sessionsDone: 2,
      sessionsTotal: 2,
      icon: Icons.bug_report,
      date: DateTime.utc(2026, 1, 10),
      color: AppColors.danger,
    ),
  ];

  // Track selected day's tasks
  List<Task> get _tasksForSelectedDay {
    if (_selectedDay == null) return [];
    return _tasks.where((t) => isSameDay(t.date, _selectedDay)).toList();
  }

  List<Task> _getTasksForDay(DateTime day) {
    return _tasks
        .where(
          (t) =>
              t.date.year == day.year &&
              t.date.month == day.month &&
              t.date.day == day.day,
        )
        .toList();
  }

  // Calculate overall progress for a day (0..1)
  double _dayProgress(DateTime day) {
    final tasks = _tasks.where((t) => isSameDay(t.date, day)).toList();
    if (tasks.isEmpty) return 0.0;

    double total = 0;
    for (var task in tasks) {
      total += task.sessionsDone / task.sessionsTotal;
    }
    return total / tasks.length; // average progress
  }

  @override
  Widget build(BuildContext context) {
    final theme = CupertinoTheme.of(context);

    return CupertinoPageScaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Calendar'),
        backgroundColor: theme.scaffoldBackgroundColor,
        border: null,
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Calendar
            Padding(
              padding: EdgeInsets.all(AppRadii.l),
              child: Container(
                padding: const EdgeInsets.all(AppRadii.m),
                decoration: BoxDecoration(
                  color: AppColors.surfaceAlt,
                  borderRadius: BorderRadius.circular(AppRadii.xl),
                  border: Border.all(color: AppColors.outline, width: 1.7),
                ),
                child: TableCalendar(
                  focusedDay: _focusedDay,
                  firstDay: DateTime.utc(2020, 1, 1),
                  lastDay: DateTime.utc(2030, 12, 31),
                  calendarFormat: CalendarFormat.month,
                  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },
                  calendarBuilders: CalendarBuilders(
                    defaultBuilder: (context, day, _) =>
                        _buildDayCell(day, isToday: false),
                    todayBuilder: (context, day, _) =>
                        _buildDayCell(day, isToday: true),
                    selectedBuilder: (context, day, _) =>
                        _buildDayCell(day, isSelected: true),
                    outsideBuilder: (context, day, _) =>
                        _buildDayCell(day, isOutside: true),
                  ),
                  daysOfWeekStyle: const DaysOfWeekStyle(
                    weekdayStyle: TextStyle(color: AppColors.textMuted),
                    weekendStyle: TextStyle(color: AppColors.textMuted),
                  ),
                  calendarStyle: const CalendarStyle(
                    outsideDaysVisible: true,
                    isTodayHighlighted: false,
                    weekendTextStyle: TextStyle(color: AppColors.textMuted),
                    defaultTextStyle: TextStyle(color: AppColors.textMuted),
                  ),
                  headerStyle: const HeaderStyle(
                    formatButtonVisible: false,
                    formatButtonTextStyle: TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 14,
                    ),
                    titleCentered: true,
                    titleTextStyle: TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 18,
                    ),
                    leftChevronIcon: Icon(
                      Icons.chevron_left,
                      color: AppColors.textMuted,
                    ),
                    rightChevronIcon: Icon(
                      Icons.chevron_right,
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 5),

            // Summary
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.surfaceAlt,
                  borderRadius: BorderRadius.circular(AppRadii.xl),
                  border: Border.all(color: AppColors.outline, width: 1.7),
                ),
                padding: const EdgeInsets.symmetric(vertical: 20),

                child: _buildSummary(),
              ),
            ),

            const SizedBox(height: 12),
            // Task Cards for selected day
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _tasksForSelectedDay.length,
                itemBuilder: (context, index) {
                  final task = _tasksForSelectedDay[index];
                  return Dismissible(
                    key: ValueKey(task.title),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.danger,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'Remove Task',
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 8),
                          const Icon(
                            Icons.delete,
                            color: AppColors.text,
                            size: 28,
                          ),
                        ],
                      ),
                    ),
                    onDismissed: (_) {
                      setState(() {
                        _tasks.remove(task);
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceAlt,
                        border: Border.all(
                          color: AppColors.outline,
                          width: 1.7,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: task.color,
                            ),
                            child: Icon(
                              task.icon,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  task.title,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  task.progressText,
                                  style: const TextStyle(
                                    color: Colors.white54,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '${task.duration} mins',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                _formatTime(task.duration),
                                style: const TextStyle(
                                  color: Colors.white54,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Format duration
  String _formatTime(int mins) {
    final h = mins ~/ 60;
    final m = mins % 60;
    return h > 0 ? '(${h}h ${m}m)' : '(${m}m)';
  }

  Widget _buildDayCell(
    DateTime day, {
    bool isToday = false,
    bool isSelected = false,
    bool isOutside = false,
  }) {
    final progress = _dayProgress(day); // 0.0 to 1.0
    final hasProgress = progress > 0;

    final Color borderColor = Colors.grey.shade700;
    final Color progressColor = AppColors.primary;
    final Color bgColor = isToday || isSelected
        ? AppColors.primary.withOpacity(0.25)
        : Colors.transparent;
    final Color textColor = isOutside
        ? AppColors.textMuted
        : hasProgress
        ? AppColors.text
        : AppColors.textMuted;

    return Container(
      margin: const EdgeInsets.all(7),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Base circle
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: borderColor, width: 1.0),
              color: bgColor,
            ),
          ),
          // Progress circle
          if (hasProgress)
            SizedBox(
              width: 36,
              height: 36,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 4,
                color: progressColor,
                backgroundColor: Colors.transparent,
              ),
            ),
          // Day number
          Text(
            '${day.day}',
            style: TextStyle(color: textColor, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildSummary() {
    final selectedDay = _selectedDay ?? _focusedDay;
    final tasksForDay = _getTasksForDay(selectedDay);
    if (tasksForDay.isEmpty) {
      return const Center(
        child: Text(
          "No tasks for this day",
          style: TextStyle(color: Colors.white54),
        ),
      );
    }

    final total = tasksForDay.fold<int>(0, (sum, t) => sum + t.totalDuration);
    final worked = tasksForDay.fold<int>(0, (sum, t) => sum + t.duration);
    final sessions = tasksForDay.fold<int>(0, (sum, t) => sum + t.sessionsDone);
    final progress = (worked / total * 100).toStringAsFixed(1);

    return Row(
      children: [
        Expanded(
          child: _SummaryItem(title: 'Progress', value: '$progress%'),
        ),
        const _VerticalDivider(),
        Expanded(
          child: _SummaryItem(title: 'Worked', value: '$worked mins'),
        ),
        const _VerticalDivider(),
        Expanded(
          child: _SummaryItem(title: 'Sessions', value: '$sessions'),
        ),
      ],
    );
  }
}

// Summary item widget
class _SummaryItem extends StatelessWidget {
  final String title;
  final String value;

  const _SummaryItem({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: const TextStyle(fontSize: 13, color: Colors.white54),
        ),
      ],
    );
  }
}

// Vertical divider
class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 40, color: Colors.white24);
  }
}
