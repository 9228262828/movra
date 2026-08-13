import 'package:flutter/material.dart';

class RoutineStep {
  final String id;
  final String title;
  final int seconds;

  const RoutineStep({
    required this.id,
    required this.title,
    required this.seconds,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'seconds': seconds,
      };

  factory RoutineStep.fromJson(Map<String, dynamic> json) {
    return RoutineStep(
      id: json['id'] as String,
      title: json['title'] as String,
      seconds: (json['seconds'] as num?)?.toInt() ?? 300,
    );
  }
}

class Routine {
  final String id;
  final String name;
  final String subtitle;
  final int colorValue;
  final List<RoutineStep> steps;
  final DateTime createdAt;
  final bool favorite;

  const Routine({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.colorValue,
    required this.steps,
    required this.createdAt,
    required this.favorite,
  });

  int get totalSeconds =>
      steps.fold(0, (total, step) => total + step.seconds);

  Routine copyWith({
    String? name,
    String? subtitle,
    int? colorValue,
    List<RoutineStep>? steps,
    bool? favorite,
  }) {
    return Routine(
      id: id,
      name: name ?? this.name,
      subtitle: subtitle ?? this.subtitle,
      colorValue: colorValue ?? this.colorValue,
      steps: steps ?? this.steps,
      createdAt: createdAt,
      favorite: favorite ?? this.favorite,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'subtitle': subtitle,
        'colorValue': colorValue,
        'steps': steps.map((e) => e.toJson()).toList(),
        'createdAt': createdAt.toIso8601String(),
        'favorite': favorite,
      };

  factory Routine.fromJson(Map<String, dynamic> json) {
    return Routine(
      id: json['id'] as String,
      name: json['name'] as String,
      subtitle: json['subtitle'] as String? ?? '',
      colorValue: (json['colorValue'] as num?)?.toInt() ?? 0xFF5B67F1,
      steps: (json['steps'] as List? ?? [])
          .map((e) => RoutineStep.fromJson(
                Map<String, dynamic>.from(e as Map),
              ))
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      favorite: json['favorite'] as bool? ?? false,
    );
  }
}

class RoutineRun {
  final String id;
  final String routineId;
  final String routineName;
  final DateTime startedAt;
  final DateTime finishedAt;
  final int completedSteps;

  const RoutineRun({
    required this.id,
    required this.routineId,
    required this.routineName,
    required this.startedAt,
    required this.finishedAt,
    required this.completedSteps,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'routineId': routineId,
        'routineName': routineName,
        'startedAt': startedAt.toIso8601String(),
        'finishedAt': finishedAt.toIso8601String(),
        'completedSteps': completedSteps,
      };

  factory RoutineRun.fromJson(Map<String, dynamic> json) {
    return RoutineRun(
      id: json['id'] as String,
      routineId: json['routineId'] as String,
      routineName: json['routineName'] as String,
      startedAt: DateTime.parse(json['startedAt'] as String),
      finishedAt: DateTime.parse(json['finishedAt'] as String),
      completedSteps: (json['completedSteps'] as num?)?.toInt() ?? 0,
    );
  }
}
