import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/routine_service.dart';
import '../widgets/movra_nav_bar.dart';
import '../widgets/routine_form.dart';
import 'loops_screen.dart';
import 'history_screen.dart';
import 'player_screen.dart';

class HomeScreen extends StatefulWidget {
  final RoutineService service;

  const HomeScreen({
    super.key,
    required this.service,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  Future<void> addRoutine() async {
    final routine = await showModalBottomSheet<Routine>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const RoutineFormSheet(),
    );

    if (routine != null) {
      await widget.service.addRoutine(routine);
    }
  }

  void startRoutine([Routine? routine]) {
    final target = routine ?? widget.service.firstFavorite;
    if (target == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlayerScreen(
          service: widget.service,
          routine: target,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      LoopsScreen(
        service: widget.service,
        onStart: startRoutine,
        onCreate: addRoutine,
      ),
      HistoryScreen(service: widget.service),
    ];

    return Scaffold(
      extendBody: true,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 240),
        child: KeyedSubtree(
          key: ValueKey(index),
          child: pages[index],
        ),
      ),
      bottomNavigationBar: MovraNavBar(
        index: index,
        onChanged: (value) => setState(() => index = value),
        onStart: () => startRoutine(),
      ),
    );
  }
}
