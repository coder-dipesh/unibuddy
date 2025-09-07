// ignore_for_file: deprecated_member_use

import 'dart:math' as math;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:unibuddy/src/app_router.dart';
import 'package:unibuddy/src/icons/app_svg_icon.dart';
import 'package:unibuddy/src/screens/pomorodo_screen.dart';
import 'package:unibuddy/widgets/app_fab.dart';
import '../theme/app_tokens.dart';
import 'package:table_calendar/table_calendar.dart';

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

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CupertinoTheme.of(context);

    return CupertinoPageScaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      child: Stack(
        children: [
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpace.lg,
                AppSpace.md,
                AppSpace.lg,
                AppSpace.lg,
              ),
              children: [
                const _Header(),
                const SizedBox(height: AppSpace.lg),
                const StatsStrip(),
                const SizedBox(height: AppSpace.md),

                _CalendarScreenState(),
                const SizedBox(height: AppSpace.lg),
                const _SectionTitle(
                  title: 'Recent Task',
                  trailing: 'View All',
                  withDayChip: true,
                ),
                const SizedBox(height: AppSpace.md),
                const _RecentTasksList(),
                const SizedBox(height: 80),
              ],
            ),
          ),
          const FloatingActionMenu(), // <- FAB menu
        ],
      ),
    );
  }
}

// ----------------- HEADER -----------------

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              CupertinoIcons.calendar,
              size: 16,
              color: AppColors.textMuted,
            ),
            const SizedBox(width: 6),
            const Text(
              '18 August , 2025',
              style: TextStyle(color: AppColors.textMuted, fontSize: 13),
            ),
            const Spacer(),
            CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () {
                Navigator.of(
                  context,
                  rootNavigator: true,
                ).pushNamed(AppRouter.app_notification);
              },
              child: Stack(
                clipBehavior: Clip.none,
                children: const [
                  AppSvgIcon(
                    'assets/icons/notification.svg',
                    size: 24,
                    color: AppColors.text,
                  ),
                  Positioned(
                    right: -2,
                    top: -2,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: SizedBox(width: 8, height: 8),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),

        // Greeting row
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hey, Dipesh 👋',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: AppColors.text,
                    ),
                  ),
                  EditableInlineCaption(
                    initialText: "Pursuing a master’s degree",
                  ),
                ],
              ),
            ),
            const _DayChip(),
          ],
        ),
      ],
    );
  }
}

/// Inline editable caption
class EditableInlineCaption extends StatefulWidget {
  const EditableInlineCaption({
    super.key,
    this.initialText = "Pursuing a master’s degree",
    this.onChanged,
  });

  final String initialText;
  final ValueChanged<String>? onChanged;

  @override
  State<EditableInlineCaption> createState() => _EditableInlineCaptionState();
}

class _EditableInlineCaptionState extends State<EditableInlineCaption> {
  bool _isEditing = false;
  late final TextEditingController _ctrl;
  late final FocusNode _focus;
  String _saved = "";

  @override
  void initState() {
    super.initState();
    _saved = widget.initialText;
    _ctrl = TextEditingController(text: _saved);
    _focus = FocusNode();

    // Auto-save when focus is lost
    _focus.addListener(() {
      if (!_focus.hasFocus && _isEditing) {
        _commit();
      }
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _startEdit() {
    setState(() => _isEditing = true);
    // move caret to end & focus
    _ctrl.selection = TextSelection.collapsed(offset: _ctrl.text.length);
    Future.microtask(() => _focus.requestFocus());
  }

  void _commit() {
    setState(() {
      _saved = _ctrl.text.trim();
      _isEditing = false;
    });
    widget.onChanged?.call(_saved);
  }

  void _cancel() {
    setState(() {
      _ctrl.text = _saved;
      _isEditing = false;
    });
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    const labelStyle = TextStyle(
      color: AppColors.textMuted,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      overflow: TextOverflow.ellipsis,
    );

    const double iconTapSize = 36; // visual tap target (button width/height)
    const double iconSize = 18; // actual icon glyph size
    const double gap = 8; // space between text and icon

    return LayoutBuilder(
      builder: (context, constraints) {
        // Reserve space for the icon tap target so text doesn't occupy it.
        final maxTextWidth = (constraints.maxWidth - iconTapSize - gap).clamp(
          0.0,
          constraints.maxWidth,
        );

        Widget label = Text(
          _saved.isEmpty ? ' Type your goal here... ' : _saved,
          key: const ValueKey('label'),
          style: labelStyle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          softWrap: false,
        );

        Widget field = CupertinoTextField(
          key: const ValueKey('field'),
          focusNode: _focus,
          controller: _ctrl,
          clearButtonMode: OverlayVisibilityMode.never, // avoid stealing space
          onTapOutside: (_) => _commit(),
          style: const TextStyle(color: CupertinoColors.white, fontSize: 14),
          placeholder: 'Type here…',
          padding: EdgeInsets.zero, // remove internal padding so it aligns
          decoration: const BoxDecoration(color: Colors.transparent),
          maxLines: 1,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _commit(),
        );

        return Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            // Constrain text/field so the icon can sit immediately after it.
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxTextWidth),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 260),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                transitionBuilder: (child, animation) {
                  return SizeTransition(
                    sizeFactor: animation,
                    axis: Axis.horizontal,
                    axisAlignment: -1.0, // animate from left to right
                    child: child,
                  );
                },
                child: _isEditing ? field : label,
              ),
            ),
            const SizedBox(width: gap),

            // The edit button (fixed tap area so layout is stable)
            SizedBox(
              width: iconTapSize,
              height: iconTapSize,
              child: CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: _isEditing ? _commit : _startEdit,
                child: AppSvgIcon(
                  'assets/icons/edit.svg',
                  size: iconSize,
                  color: AppColors.textMuted,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// --------- Day chip button for the section title
class _DayChip extends StatefulWidget {
  const _DayChip({
    super.key,
    this.initial = 'Day',
    this.options = const ['Day', 'Week', 'Month', 'Year'],
    this.onChanged,
  });

  final String initial;
  final List<String> options;
  final ValueChanged<String>? onChanged;

  @override
  State<_DayChip> createState() => _DayChipState();
}

class _DayChipState extends State<_DayChip> {
  late String _value;
  bool _open = false;

  @override
  void initState() {
    super.initState();
    _value = widget.initial;
  }

  Future<void> _showSheet() async {
    setState(() => _open = true);

    final picked = await showCupertinoModalPopup<String>(
      context: context,
      barrierColor: const Color(0x99000000),
      builder: (ctx) => CupertinoActionSheet(
        message: const Text('View schedule by'),
        actions: [
          for (final opt in widget.options)
            CupertinoActionSheetAction(
              onPressed: () => Navigator.pop(ctx, opt),
              isDefaultAction: opt == _value,
              child: Text(opt),
            ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(ctx),
          isDestructiveAction: false,
          child: const Text('Cancel'),
        ),
      ),
    );

    if (!mounted) return;
    setState(() => _open = false);

    if (picked != null && picked != _value) {
      setState(() => _value = picked);
      widget.onChanged?.call(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: _showSheet,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadii.s),
          border: Border.all(color: AppColors.outline),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _value,
              style: const TextStyle(fontSize: 14, color: AppColors.textMuted),
            ),
            const SizedBox(width: 6),
            AnimatedRotation(
              duration: const Duration(milliseconds: 140),
              turns: _open ? 0.5 : 0.0, // rotate chevron when open
              child: const AppSvgIcon(
                'assets/icons/arrow-down.svg',
                color: AppColors.textMuted,
                size: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------  STATS STRIP -----------------

class StatsStrip extends StatelessWidget {
  const StatsStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1E26), // dark panel
        borderRadius: BorderRadius.circular(28),
      ),
      child: SizedBox(
        height: 115, // 132–160 looks great
        child: Row(
          children: const [
            Expanded(
              child: _StatTicket(number: '4', label: 'Task', showCheck: false),
            ),
            _DashedSeparator(),
            Expanded(
              child: _StatTicket(
                number: '6',
                label: 'Projects',
                showCheck: false,
              ),
            ),
            _DashedSeparator(),
            Expanded(
              child: _StatTicket(number: '2', label: 'Finish', showCheck: true),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedSeparator extends StatelessWidget {
  const _DashedSeparator();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      child: Center(
        child: SizedBox(
          width: 2.4,
          height: double.infinity,
          child: CustomPaint(
            painter: _VerticalDashedPainter(
              dashColor: const Color(0xFFB7C2D0).withOpacity(.65),
              gap: 9,
              dash: 5,
              strokeWidth: 2,
            ),
          ),
        ),
      ),
    );
  }
}

class _StatTicket extends StatelessWidget {
  final String number;
  final String label;
  final bool showCheck;

  const _StatTicket({
    required this.number,
    required this.label,
    this.showCheck = true,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        final h = constraints.maxHeight;

        final numberSize = (h * 0.30).clamp(34.0, 56.0);
        final labelSize = (h * 0.15).clamp(13.0, 20.0);
        final checkSize = (h * 0.12).clamp(14.0, 20.0);

        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.l),
            border: Border.all(color: AppColors.text, width: 1.4),
            gradient: const LinearGradient(
              colors: [Color(0xFF4DA3FF), Color(0xFF2C72FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // White rings background
              // concentric rings overlay (clipped to rounded card to prevent overflow)
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(
                    AppRadii.xl,
                  ), // same as the card corner
                  child: CustomPaint(
                    painter: _ClippedRingsPainter(
                      color: const Color(0xFFFFFFFF),
                      strokeWidth: 1.6,
                      opacityTop: 0.06, // fade near center
                      opacityBottom: 0.18, // stronger near bottom
                      cornerRadius: 22,
                    ),
                  ),
                ),
              ),

              // Foreground content
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    number,
                    style: TextStyle(
                      color: CupertinoColors.white,
                      fontSize: numberSize,
                      fontWeight: FontWeight.w800,
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (showCheck)
                        Container(
                          width: checkSize,
                          height: checkSize,
                          decoration: const BoxDecoration(
                            color: CupertinoColors.systemGreen,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            CupertinoIcons.check_mark,
                            size: checkSize * 0.6,
                            color: CupertinoColors.white,
                          ),
                        ),
                      if (showCheck) const SizedBox(width: 5),
                      Text(
                        label,
                        style: TextStyle(
                          color: CupertinoColors.white.withOpacity(.9),
                          fontSize: labelSize,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Draws a center vertical dashed line like your mock.
class _VerticalDashedPainter extends CustomPainter {
  final Color dashColor;
  final double dash;
  final double gap;
  final double strokeWidth;

  _VerticalDashedPainter({
    required this.dashColor,
    this.dash = 10,
    this.gap = 10,
    this.strokeWidth = 2,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = dashColor
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final x = size.width / 2;
    double y = 6;
    while (y < size.height - 6) {
      canvas.drawLine(
        Offset(x, y),
        Offset(x, math.min(y + dash, size.height - 6)),
        paint,
      );
      y += dash + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _VerticalDashedPainter old) =>
      old.dashColor != dashColor ||
      old.dash != dash ||
      old.gap != gap ||
      old.strokeWidth != strokeWidth;
}

// ----------------- CLIPPED RINGS PAINTER -----------------

/// Paints concentric arcs/rings from bottom center, clipped to a rounded rectangle.
class _ClippedRingsPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double opacityTop;
  final double opacityBottom;
  final double cornerRadius;

  _ClippedRingsPainter({
    required this.color,
    this.strokeWidth = 2,
    this.opacityTop = 0.06,
    this.opacityBottom = 0.18,
    this.cornerRadius = 22,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(cornerRadius));
    canvas.save();
    canvas.clipRRect(rrect);

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final origin = Offset(size.width / 2, size.height * 1.45);
    final radii = <double>[
      size.height * 0.55,
      size.height * 0.65,
      size.height * 0.75,
      size.height * 0.85,
      size.height * 0.95,
    ];

    for (int i = 0; i < radii.length; i++) {
      final opacity =
          opacityTop + (opacityBottom - opacityTop) * (i / (radii.length - 1));
      paint.color = color.withOpacity(opacity);
      final arcRect = Rect.fromCircle(center: origin, radius: radii[i]);
      canvas.drawArc(arcRect, math.pi, math.pi, false, paint);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ClippedRingsPainter old) =>
      old.color != color ||
      old.strokeWidth != strokeWidth ||
      old.opacityTop != opacityTop ||
      old.opacityBottom != opacityBottom ||
      old.cornerRadius != cornerRadius;
}

// ----------------- SECTIONS -----------------

class _SectionTitle extends StatelessWidget {
  final String title;
  final String trailing;
  final bool withDayChip;
  const _SectionTitle({
    required this.title,
    required this.trailing,
    this.withDayChip = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppColors.text,
          ),
        ),
        CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {},
          child: Text(
            trailing,
            style: const TextStyle(color: AppColors.textMuted, fontSize: 16),
          ),
        ),
      ],
    );
  }
}

class _CalendarScreenState extends StatelessWidget {
  final DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  final List<Task> _tasks = [
    Task(
      title: 'Design User Interface (UI)',
      duration: 120,
      totalDuration: 180,
      sessionsDone: 3,
      sessionsTotal: 5,
      icon: Icons.design_services,
      date: DateTime.utc(2025, 9, 1),
      color: AppColors.action,
    ),
    Task(
      title: 'Create Wireframes',
      duration: 60,
      totalDuration: 120,
      sessionsDone: 2,
      sessionsTotal: 4,
      icon: Icons.crop_square,
      date: DateTime.utc(2025, 9, 2),
      color: AppColors.danger,
    ),
    Task(
      title: 'Designing Brand Logos',
      duration: 25,
      totalDuration: 150,
      sessionsDone: 4,
      sessionsTotal: 6,
      icon: Icons.brush,
      date: DateTime.utc(2025, 9, 2),
      color: AppColors.success,
    ),
    Task(
      title: 'Develop Landing Page',
      duration: 90,
      totalDuration: 120,
      sessionsDone: 3,
      sessionsTotal: 4,
      icon: Icons.web,
      date: DateTime.utc(2025, 9, 2),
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
      date: DateTime.utc(2025, 9, 19),
      color: AppColors.danger,
    ),
    Task(
      title: 'Implement Feature X',
      duration: 100,
      totalDuration: 150,
      sessionsDone: 3,
      sessionsTotal: 5,
      icon: Icons.build,
      date: DateTime.utc(2025, 9, 19),
      color: AppColors.success,
    ),
    Task(
      title: 'UX Research',
      duration: 60,
      totalDuration: 80,
      sessionsDone: 2,
      sessionsTotal: 2,
      icon: Icons.search,
      date: DateTime.utc(2025, 9, 19),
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
      date: DateTime.utc(2025, 9, 15),
      color: AppColors.success,
    ),
    Task(
      title: 'API Integration',
      duration: 90,
      totalDuration: 120,
      sessionsDone: 3,
      sessionsTotal: 4,
      icon: Icons.link,
      date: DateTime.utc(2025, 9, 15),
      color: AppColors.action,
    ),
    Task(
      title: 'Performance Testing',
      duration: 50,
      totalDuration: 80,
      sessionsDone: 1,
      sessionsTotal: 2,
      icon: Icons.speed,
      date: DateTime.utc(2025, 9, 15),
      color: AppColors.danger,
    ),
    Task(
      title: 'Client Feedback Review',
      duration: 40,
      totalDuration: 50,
      sessionsDone: 1,
      sessionsTotal: 1,
      icon: Icons.feedback,
      date: DateTime.utc(2025, 9, 16),
      color: AppColors.action,
    ),
    Task(
      title: 'Design QA',
      duration: 60,
      totalDuration: 90,
      sessionsDone: 2,
      sessionsTotal: 3,
      icon: Icons.check_circle,
      date: DateTime.utc(2025, 9, 18),
      color: AppColors.success,
    ),
    Task(
      title: 'Marketing Material Design',
      duration: 80,
      totalDuration: 120,
      sessionsDone: 2,
      sessionsTotal: 3,
      icon: Icons.mark_email_read,
      date: DateTime.utc(2025, 9, 21),
      color: AppColors.action,
    ),
    Task(
      title: 'Prototype Presentation',
      duration: 70,
      totalDuration: 100,
      sessionsDone: 2,

      sessionsTotal: 2,
      icon: Icons.present_to_all,
      date: DateTime.utc(2025, 9, 25),
      color: AppColors.action,
    ),
    Task(
      title: 'Bug Fixing Sprint',
      duration: 60,
      totalDuration: 90,
      sessionsDone: 2,
      sessionsTotal: 3,
      icon: Icons.bug_report,
      date: DateTime.utc(2025, 9, 25),
      color: AppColors.danger,
    ),
    Task(
      title: 'User Survey',
      duration: 50,
      totalDuration: 60,
      sessionsDone: 1,
      sessionsTotal: 1,
      icon: Icons.question_answer,
      date: DateTime.utc(2025, 9, 25),
      color: AppColors.action,
    ),
    Task(
      title: 'Prepare Demo Video',
      duration: 90,
      totalDuration: 120,
      sessionsDone: 3,
      sessionsTotal: 4,
      icon: Icons.videocam,
      date: DateTime.utc(2025, 9, 25),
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
    return Container(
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
                  // setState(() {
                  //   _selectedDay = selectedDay;
                  //   _focusedDay = focusedDay;
                  // });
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
        ],
      ),
    );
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
            decoration: BoxDecoration(shape: BoxShape.circle, color: bgColor),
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
}

class _RecentTasksList extends StatelessWidget {
  const _RecentTasksList();

  @override
  Widget build(BuildContext context) {
    final List<Task> allTasks = _CalendarScreenState()._tasks;

    // Sort tasks by date (most recent first)
    final recentTasks = List<Task>.from(allTasks)
      ..sort((a, b) => b.date.compareTo(a.date));

    final displayTasks = recentTasks.take(5).toList();

    return Column(
      children: displayTasks.map((task) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.outline, width: 1.2),
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: task.color.withOpacity(0.8),
                child: Icon(task.icon, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          CupertinoIcons.time,
                          size: 14,
                          color: AppColors.textMuted,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          task.progressText,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.textMuted,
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
                      builder: (context) =>
                          PomodoroScreen(taskTitle: task.title),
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
      }).toList(),
    );
  }
}
