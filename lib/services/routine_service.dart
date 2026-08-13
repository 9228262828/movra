import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';

class RoutineService extends ChangeNotifier {
  static const _routinesKey = 'movra_routines';
  static const _runsKey = 'movra_runs';

  List<Routine> routines = [];
  List<RoutineRun> runs = [];
  bool loaded = false;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();

    final routinesRaw = prefs.getString(_routinesKey);
    if (routinesRaw != null) {
      try {
        routines = (jsonDecode(routinesRaw) as List)
            .map((e) => Routine.fromJson(
                  Map<String, dynamic>.from(e as Map),
                ))
            .toList();
      } catch (_) {
        routines = [];
      }
    }

    final runsRaw = prefs.getString(_runsKey);
    if (runsRaw != null) {
      try {
        runs = (jsonDecode(runsRaw) as List)
            .map((e) => RoutineRun.fromJson(
                  Map<String, dynamic>.from(e as Map),
                ))
            .toList();
      } catch (_) {
        runs = [];
      }
    }

    if (routines.isEmpty) {
      routines = _starterRoutines();
    }

    loaded = true;
    notifyListeners();
  }

  List<Routine> _starterRoutines() {
    final now = DateTime.now();
    return [
      Routine(
        id: 'morning',
        name: 'Morning Flow',
        subtitle: 'Start clean, move easy.',
        colorValue: 0xFF5B67F1,
        createdAt: now,
        favorite: true,
        steps: const [
          RoutineStep(id: 'm1', title: 'Water & wake up', seconds: 180),
          RoutineStep(id: 'm2', title: 'Shower', seconds: 600),
          RoutineStep(id: 'm3', title: 'Get ready', seconds: 720),
          RoutineStep(id: 'm4', title: 'Pack essentials', seconds: 300),
        ],
      ),
      Routine(
        id: 'reset',
        name: 'Quick Reset',
        subtitle: 'Tidy the room, reset the head.',
        colorValue: 0xFFFF7A59,
        createdAt: now,
        favorite: false,
        steps: const [
          RoutineStep(id: 'r1', title: 'Clear surfaces', seconds: 300),
          RoutineStep(id: 'r2', title: 'Put things back', seconds: 360),
          RoutineStep(id: 'r3', title: 'Final sweep', seconds: 240),
        ],
      ),
      Routine(
        id: 'focus',
        name: 'Focus Sprint',
        subtitle: 'One thing. No drift.',
        colorValue: 0xFF24B8A6,
        createdAt: now,
        favorite: true,
        steps: const [
          RoutineStep(id: 'f1', title: 'Prepare space', seconds: 120),
          RoutineStep(id: 'f2', title: 'Deep work', seconds: 1500),
          RoutineStep(id: 'f3', title: 'Wrap up', seconds: 180),
        ],
      ),
    ];
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _routinesKey,
      jsonEncode(routines.map((e) => e.toJson()).toList()),
    );
    await prefs.setString(
      _runsKey,
      jsonEncode(runs.map((e) => e.toJson()).toList()),
    );
  }

  Future<void> addRoutine(Routine routine) async {
    routines = [routine, ...routines];
    await _save();
    notifyListeners();
  }

  Future<void> updateRoutine(Routine routine) async {
    routines = routines.map((e) => e.id == routine.id ? routine : e).toList();
    await _save();
    notifyListeners();
  }

  Future<void> deleteRoutine(String id) async {
    routines = routines.where((e) => e.id != id).toList();
    await _save();
    notifyListeners();
  }

  Future<void> toggleFavorite(String id) async {
    final routine = routines.firstWhere((e) => e.id == id);
    await updateRoutine(
      routine.copyWith(favorite: !routine.favorite),
    );
  }

  Routine? get firstFavorite {
    final matches = routines.where((e) => e.favorite);
    if (matches.isNotEmpty) return matches.first;
    return routines.isEmpty ? null : routines.first;
  }

  Future<void> addRun(RoutineRun run) async {
    runs = [run, ...runs];
    await _save();
    notifyListeners();
  }
}
