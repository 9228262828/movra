import 'package:flutter/material.dart';

import '../models/models.dart';
import '../services/routine_service.dart';
import '../widgets/movra_nav_bar.dart';
import '../widgets/routine_form.dart';
import 'history_screen.dart';
import 'loops_screen.dart';
import 'player_screen.dart';
import 'settings_screen.dart';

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

    if (target == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Create a routine first.',
          ),
        ),
      );
      return;
    }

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

  void openSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SettingsScreen(
          service: widget.service,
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
      HistoryScreen(
        service: widget.service,
      ),
    ];

    return Scaffold(
      extendBody: true,

      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Positioned.fill(
              child: AnimatedSwitcher(
                duration: const Duration(
                  milliseconds: 240,
                ),
                child: KeyedSubtree(
                  key: ValueKey(index),
                  child: pages[index],
                ),
              ),
            ),

            /// Settings Button
            Positioned(
              top: 18,
              right: 100,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: openSettings,
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: .07,
                          ),
                          blurRadius: 20,
                          offset: const Offset(
                            0,
                            8,
                          ),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.tune_rounded,
                      color: Color(0xFF5B67F1),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: MovraNavBar(
        index: index,
        onChanged: (value) {
          setState(() {
            index = value;
          });
        },
        onStart: () => startRoutine(),
      ),
    );
  }
}