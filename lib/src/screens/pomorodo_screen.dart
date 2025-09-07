import 'dart:async';
import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:unibuddy/src/theme/app_tokens.dart';
import 'package:confetti/confetti.dart';
import 'package:vibration/vibration.dart';

class PomodoroScreen extends StatefulWidget {
  final String taskTitle;

  const PomodoroScreen({super.key, required this.taskTitle});

  @override
  State<PomodoroScreen> createState() => _PomodoroScreenState();
}

class _PomodoroScreenState extends State<PomodoroScreen>
    with SingleTickerProviderStateMixin {
  static const int workDuration = 1 * 10;
  static const int shortBreakDuration = 1 * 10;
  static const int longBreakDuration = 1 * 10;
  int completedWorkSessions = 0;
  final int totalSessions = 8;
  int totalStepsCompleted = 0;
  late ConfettiController _confettiController;

  late Timer timer;
  bool isRunning = false;
  bool isWorkSession = true;
  int currentSession = 0;
  int remainingTime = workDuration;
  bool showModal = false;
  String modalTitle = "";
  String modalSubtitle = "";
  IconData modalIcon = Icons.celebration;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 3),
    );
  }

  Future<void> triggerVibration() async {
    try {
      if (await Vibration.hasVibrator() ?? false) {
        Vibration.vibrate(duration: 400);
      }
    } catch (e) {
      debugPrint("Vibration error: $e");
    }
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (remainingTime > 0) {
        setState(() => remainingTime--);
      } else {
        timer.cancel();
        triggerVibration();

        if (completedWorkSessions + (isWorkSession ? 1 : 0) >= totalSessions) {
          setState(() {
            modalTitle = "All Done!";
            modalSubtitle = "You’ve finished all Pomodoro sessions.";
            modalIcon = Icons.emoji_events_outlined;
            showModal = true;
            isRunning = false;
          });
          _confettiController.play();

          Future.delayed(const Duration(seconds: 5), () {
            if (mounted) {
              setState(() {
                showModal = false;
              });
            }
          });
          return;
        }

        setState(() {
          advanceSession();
          setModalContent();
          showModal = true;
        });

        Future.delayed(const Duration(seconds: 3), () {
          if (mounted) {
            setState(() {
              showModal = false;
              startTimer();
            });
          }
        });
      }
    });
    setState(() => isRunning = true);
  }

  void pauseTimer() {
    timer.cancel();
    setState(() => isRunning = false);
  }

  void resetTimer() {
    timer.cancel();
    setState(() {
      isRunning = false;
      completedWorkSessions = 0;
      isWorkSession = true;
      remainingTime = workDuration;
    });
  }

  void skipSession() {
    timer.cancel();
    setModalContent();
    setState(() {
      advanceSession();
      isRunning = false;
    });
  }

  void advanceSession() {
    totalStepsCompleted++;
    if (isWorkSession) completedWorkSessions++;

    isWorkSession = !isWorkSession;

    remainingTime = isWorkSession
        ? workDuration
        : (completedWorkSessions % 3 == 0
              ? longBreakDuration
              : shortBreakDuration);
  }

  void setModalContent() {
    if (completedWorkSessions >= totalSessions) {
      modalTitle = "Congrtulations!";
      modalSubtitle = "You’ve finished your task sessions.";
      modalIcon = Icons.emoji_events_outlined;
    } else if (isWorkSession) {
      modalTitle = "Focus Time";
      modalSubtitle = "Let's get back to work.";
      modalIcon = Icons.play_arrow_rounded;
    } else if (completedWorkSessions % 3 == 0) {
      modalTitle = "Time for Long Break";
      modalSubtitle = "Well done! Enjoy a longer break.";
      modalIcon = Icons.self_improvement_outlined;
    } else {
      modalTitle = "Time for Short Break";
      modalSubtitle = "Take a quick breather.";
      modalIcon = Icons.coffee_outlined;
    }
  }

  String get timeString {
    final minutes = remainingTime ~/ 60;
    final seconds = remainingTime % 60;
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  double get progress {
    int total;

    if (isWorkSession) {
      total = workDuration;
    } else {
      // Use logic from your advanceSession()
      total = (completedWorkSessions % 3 == 0)
          ? longBreakDuration
          : shortBreakDuration;
    }

    return 1 - (remainingTime / total);
  }

  @override
  void dispose() {
    _confettiController.dispose();
    if (timer.isActive) timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(widget.taskTitle),
        previousPageTitle: '',
      ),

      child: Padding(
        padding: const EdgeInsets.all(AppRadii.l),
        child: Container(
          height: 500,
          padding: const EdgeInsets.all(AppRadii.m),
          decoration: BoxDecoration(
            color: AppColors.surfaceAlt,
            borderRadius: BorderRadius.circular(AppRadii.xl),
            border: Border.all(color: AppColors.outline, width: 1.7),
            shape: BoxShape.rectangle,
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 60.0,
              ),
              child: Stack(
                children: [
                  Column(
                    children: [
                      TweenAnimationBuilder<double>(
                        key: ValueKey(isWorkSession),
                        tween: Tween(begin: 0.0, end: progress),
                        duration: const Duration(milliseconds: 500),
                        builder: (context, value, child) {
                          return CustomPaint(
                            painter: TimerPainter(progress: value),
                            child: SizedBox(
                              width: 260,
                              height: 260,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.timer_outlined,
                                    color: Colors.grey,
                                    size: 24,
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    timeString,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 40,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: List.generate(8, (index) {
                                      final isActive =
                                          index == totalStepsCompleted % 8;
                                      return Container(
                                        margin: const EdgeInsets.symmetric(
                                          horizontal: 3,
                                        ),
                                        width: 10,
                                        height: 10,
                                        decoration: BoxDecoration(
                                          color: isActive
                                              ? AppColors.primary
                                              : Colors.grey.shade700,
                                          shape: BoxShape.circle,
                                        ),
                                      );
                                    }),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    isWorkSession
                                        ? "Focus Time"
                                        : (completedWorkSessions % 3 == 0
                                              ? "Long Break"
                                              : "Short Break"),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _iconButton(Icons.refresh, onPressed: resetTimer),
                          const SizedBox(width: 24),
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppColors.primary,
                                width: 2,
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              icon: Icon(
                                isRunning ? Icons.pause : Icons.play_arrow,
                                color: AppColors.primary,
                              ),
                              iconSize: 43,
                              onPressed: () {
                                isRunning ? pauseTimer() : startTimer();
                              },
                            ),
                          ),
                          const SizedBox(width: 24),
                          _iconButton(Icons.skip_next, onPressed: skipSession),
                        ],
                      ),
                    ],
                  ),
                  Align(
                    alignment: Alignment.topCenter,
                    child: ConfettiWidget(
                      confettiController: _confettiController,
                      blastDirectionality: BlastDirectionality.explosive,
                      shouldLoop: false,
                      maxBlastForce: 15,
                      minBlastForce: 10,
                      emissionFrequency: 0.05,
                      numberOfParticles: 10,
                      gravity: 0.2,
                    ),
                  ),
                  if (showModal)
                    Center(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.success,
                          borderRadius: BorderRadius.circular(AppRadii.s),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          verticalDirection: VerticalDirection.down,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  modalIcon,
                                  color: AppColors.text,
                                  size: 64,
                                ),
                              ],
                            ),
                            const SizedBox(height: 30),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  modalTitle,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.text,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  modalSubtitle,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    color: AppColors.text,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _iconButton(IconData icon, {VoidCallback? onPressed}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white),
        onPressed: onPressed,
      ),
    );
  }
}

class TimerPainter extends CustomPainter {
  final double progress;
  TimerPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final bgPaint = Paint()
      ..color = Colors.grey.shade800
      ..strokeWidth = 18
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final progressPaint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 18
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Background arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      pi * 0.75,
      pi * 1.5,
      false,
      bgPaint,
    );

    // Progress arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      pi * 0.75,
      pi * 1.5 * progress,
      false,
      progressPaint,
    );

    // Tick marks
    final tickPaint = Paint()
      ..color = Colors.grey.shade700
      ..strokeWidth = 2;

    const totalTicks = 17;
    const startAngle = 135;
    const endAngle = 405;

    for (int i = 0; i < totalTicks; i++) {
      final angle =
          (startAngle + (i * (endAngle - startAngle) / totalTicks)) * pi / 180;
      final innerRadius = radius - 25;
      final outerRadius = radius - 17;

      final p1 = Offset(
        center.dx + innerRadius * cos(angle),
        center.dy + innerRadius * sin(angle),
      );

      final p2 = Offset(
        center.dx + outerRadius * cos(angle),
        center.dy + outerRadius * sin(angle),
      );

      canvas.drawLine(p1, p2, tickPaint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
