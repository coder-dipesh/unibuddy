// //  Previous version code with working pomorodo clock
// import 'dart:async';
// import 'dart:math';
// import 'package:flutter/material.dart';

// class PomodoroScreen extends StatefulWidget {
//   const PomodoroScreen({super.key});

//   @override
//   State<PomodoroScreen> createState() => _PomodoroScreenState();
// }

// class _PomodoroScreenState extends State<PomodoroScreen>
//     with SingleTickerProviderStateMixin {
//   static const int workDuration = 25 * 60;
//   int remainingTime = workDuration;
//   late Timer timer;
//   bool isRunning = false;
//   int currentSession = 0;

//   void startTimer() {
//     timer = Timer.periodic(const Duration(seconds: 1), (_) {
//       if (remainingTime > 0) {
//         setState(() => remainingTime--);
//       } else {
//         timer.cancel();
//         setState(() {
//           currentSession = (currentSession + 1) % 8;
//           remainingTime = workDuration;
//           isRunning = false;
//         });
//       }
//     });
//     setState(() => isRunning = true);
//   }

//   void pauseTimer() {
//     timer.cancel();
//     setState(() => isRunning = false);
//   }

//   void resetTimer() {
//     timer.cancel();
//     setState(() {
//       isRunning = false;
//       remainingTime = workDuration;
//     });
//   }

//   void skipSession() {
//     timer.cancel();
//     setState(() {
//       currentSession = (currentSession + 1) % 8;
//       remainingTime = workDuration;
//       isRunning = false;
//     });
//   }

//   String get timeString {
//     final minutes = remainingTime ~/ 60;
//     final seconds = remainingTime % 60;
//     return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
//   }

//   double get progress => 1 - (remainingTime / workDuration);

//   @override
//   void dispose() {
//     if (timer.isActive) timer.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60.0),
//           child: Column(
//             children: [
//               TweenAnimationBuilder<double>(
//                 tween: Tween(begin: 0.0, end: progress),
//                 duration: const Duration(milliseconds: 500),
//                 builder: (context, value, child) {
//                   return CustomPaint(
//                     painter: TimerPainter(progress: value),
//                     child: SizedBox(
//                       width: 260,
//                       height: 260,
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const Icon(
//                             Icons.timer_outlined,
//                             color: Colors.grey,
//                             size: 24,
//                           ),
//                           const SizedBox(height: 10),
//                           Text(
//                             timeString,
//                             style: const TextStyle(
//                               color: Colors.white,
//                               fontSize: 40,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           const SizedBox(height: 12),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: List.generate(8, (index) {
//                               final isActive = index == currentSession;
//                               return Container(
//                                 margin: const EdgeInsets.symmetric(
//                                   horizontal: 3,
//                                 ),
//                                 width: 10,
//                                 height: 10,
//                                 decoration: BoxDecoration(
//                                   color: isActive
//                                       ? Colors.red
//                                       : Colors.grey.shade700,
//                                   shape: BoxShape.circle,
//                                 ),
//                               );
//                             }),
//                           ),
//                           const SizedBox(height: 8),
//                           const Text(
//                             "Stay Focus!",
//                             style: TextStyle(
//                               color: Colors.white70,
//                               fontSize: 16,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//               const SizedBox(height: 24),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   _iconButton(Icons.refresh, onPressed: resetTimer),
//                   const SizedBox(width: 24),
//                   Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Colors.red, width: 2),
//                       shape: BoxShape.circle,
//                     ),
//                     child: IconButton(
//                       icon: Icon(
//                         isRunning ? Icons.pause : Icons.play_arrow,
//                         color: Colors.red,
//                       ),
//                       iconSize: 43,
//                       onPressed: () {
//                         isRunning ? pauseTimer() : startTimer();
//                       },
//                     ),
//                   ),
//                   const SizedBox(width: 24),
//                   _iconButton(Icons.skip_next, onPressed: skipSession),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _iconButton(IconData icon, {VoidCallback? onPressed}) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.grey.shade900,
//         shape: BoxShape.circle,
//       ),
//       child: IconButton(
//         icon: Icon(icon, color: Colors.white),
//         onPressed: onPressed,
//       ),
//     );
//   }
// }

// class TimerPainter extends CustomPainter {
//   final double progress;
//   TimerPainter({required this.progress});

//   @override
//   void paint(Canvas canvas, Size size) {
//     final center = Offset(size.width / 2, size.height / 2);
//     final radius = size.width / 2;

//     final bgPaint = Paint()
//       ..color = Colors.grey.shade800
//       ..strokeWidth = 18
//       ..style = PaintingStyle.stroke
//       ..strokeCap = StrokeCap.round;

//     final progressPaint = Paint()
//       ..color = Colors.red
//       ..strokeWidth = 18
//       ..style = PaintingStyle.stroke
//       ..strokeCap = StrokeCap.round;

//     // Background arc
//     canvas.drawArc(
//       Rect.fromCircle(center: center, radius: radius),
//       pi * 0.75,
//       pi * 1.5,
//       false,
//       bgPaint,
//     );

//     // Progress arc
//     canvas.drawArc(
//       Rect.fromCircle(center: center, radius: radius),
//       pi * 0.75,
//       pi * 1.5 * progress,
//       false,
//       progressPaint,
//     );

//     // Tick marks
//     final tickPaint = Paint()
//       ..color = Colors.grey.shade700
//       ..strokeWidth = 2;

//     const totalTicks = 17;
//     const startAngle = 135;
//     const endAngle = 405;

//     for (int i = 0; i < totalTicks; i++) {
//       final angle =
//           (startAngle + (i * (endAngle - startAngle) / totalTicks)) * pi / 180;
//       final innerRadius = radius - 25;
//       final outerRadius = radius - 17;

//       final p1 = Offset(
//         center.dx + innerRadius * cos(angle),
//         center.dy + innerRadius * sin(angle),
//       );

//       final p2 = Offset(
//         center.dx + outerRadius * cos(angle),
//         center.dy + outerRadius * sin(angle),
//       );

//       canvas.drawLine(p1, p2, tickPaint);
//     }
//   }

//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => true;
// }

// UPDATE CODE BELOW WITH NEW VERSION OF POMODORO CLOCK

import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:unibuddy/src/theme/app_tokens.dart';

class PomodoroScreen extends StatefulWidget {
  const PomodoroScreen({super.key});

  @override
  State<PomodoroScreen> createState() => _PomodoroScreenState();
}

class _PomodoroScreenState extends State<PomodoroScreen>
    with SingleTickerProviderStateMixin {
  static const int workDuration = 1 * 60;
  static const int shortBreakDuration = 1 * 60;
  static const int longBreakDuration = 1 * 60;

  late Timer timer;
  bool isRunning = false;
  bool isWorkSession = true;
  int currentSession = 0;
  int remainingTime = workDuration;
  bool showModal = false;

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (remainingTime > 0) {
        setState(() => remainingTime--);
      } else {
        timer.cancel();
        setState(() {
          showModal = true;
        });
        Future.delayed(const Duration(seconds: 3), () {
          setState(() {
            showModal = false;
            advanceSession();
            startTimer();
          });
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
      remainingTime = isWorkSession ? workDuration : shortBreakDuration;
    });
  }

  void skipSession() {
    timer.cancel();
    setState(() {
      advanceSession();
      isRunning = false;
    });
  }

  void advanceSession() {
    currentSession++;
    isWorkSession = currentSession % 2 == 0;
    remainingTime = isWorkSession
        ? workDuration
        : (currentSession % 8 == 0 ? longBreakDuration : shortBreakDuration);
  }

  String get timeString {
    final minutes = remainingTime ~/ 60;
    final seconds = remainingTime % 60;
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  double get progress {
    int total = isWorkSession
        ? workDuration
        : (currentSession % 8 == 0 ? longBreakDuration : shortBreakDuration);
    return 1 - (remainingTime / total);
  }

  @override
  void dispose() {
    if (timer.isActive) timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60.0),
          child: Stack(
            children: [
              Column(
                children: [
                  TweenAnimationBuilder<double>(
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
                                  final isActive = index == currentSession % 8;
                                  return Container(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 3,
                                    ),
                                    width: 10,
                                    height: 10,
                                    decoration: BoxDecoration(
                                      color: isActive
                                          ? Colors.red
                                          : Colors.grey.shade700,
                                      shape: BoxShape.circle,
                                    ),
                                  );
                                }),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                "Stay Focus!",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 16,
                                ),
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
                          border: Border.all(color: Colors.red, width: 2),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: Icon(
                            isRunning ? Icons.pause : Icons.play_arrow,
                            color: Colors.red,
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
              if (showModal)
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.success,
                      borderRadius: BorderRadius.circular(AppRadii.s),
                    ),
                    child: const Text(
                      "🎉 Great Work! It's time to focus now.",
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.text,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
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
      ..color = Colors.red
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

