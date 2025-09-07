import 'package:flutter/material.dart';
import 'package:unibuddy/src/model/task_model.dart';

List<Task> allTasks = [
  Task(
    id: 'task1',
    title: 'Designing Brand Logos',
    icon: Icons.brush,
    color: Colors.redAccent,
    tag: 'Design',
    project: 'Portfolio',
    pomodoroDuration: 25,
    pomodoroSessions: 6,
    pomodoroSessionsDone: 4,
    status: TaskStatus.pending,
    date: DateTime.utc(2025, 12, 2),
  ),
  Task(
    id: 'task2',
    title: 'Market Research',
    icon: Icons.bar_chart,
    color: Colors.blue,
    tag: 'Marketing',
    project: 'Thesis',
    pomodoroDuration: 25,
    pomodoroSessions: 6,
    pomodoroSessionsDone: 6,
    status: TaskStatus.completed,
    date: DateTime.utc(2025, 12, 3),
  ),
];
