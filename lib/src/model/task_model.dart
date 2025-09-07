import 'package:flutter/material.dart';

enum TaskStatus { pending, completed }

class Task {
  final String id;
  final String title;
  final IconData icon;
  final Color color;
  final String tag;
  final String project;
  final TaskStatus status;

  final int pomodoroDuration; // In minutes (e.g., 25)
  final int pomodoroSessions;
  int pomodoroSessionsDone;

  final DateTime date; // For calendar view

  Task({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
    required this.tag,
    required this.project,
    this.status = TaskStatus.pending,
    this.pomodoroDuration = 25,
    required this.pomodoroSessions,
    this.pomodoroSessionsDone = 0,
    required this.date,
  });

  bool get isCompleted =>
      status == TaskStatus.completed ||
      pomodoroSessionsDone >= pomodoroSessions;

  double get progress =>
      pomodoroSessions == 0 ? 0 : pomodoroSessionsDone / pomodoroSessions;

  Task copyWith({
    String? id,
    String? title,
    IconData? icon,
    Color? color,
    String? tag,
    String? project,
    TaskStatus? status,
    int? pomodoroDuration,
    int? pomodoroSessionsTotal,
    int? pomodoroSessionsDone,
    DateTime? date,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      tag: tag ?? this.tag,
      project: project ?? this.project,
      status: status ?? this.status,
      pomodoroDuration: pomodoroDuration ?? this.pomodoroDuration,
      pomodoroSessions: pomodoroSessionsTotal ?? pomodoroSessions,
      pomodoroSessionsDone: pomodoroSessionsDone ?? this.pomodoroSessionsDone,
      date: date ?? this.date,
    );
  }
}
