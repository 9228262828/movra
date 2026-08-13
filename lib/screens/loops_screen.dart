import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/routine_service.dart';
import '../widgets/routine_ring.dart';

class LoopsScreen extends StatelessWidget {
  final RoutineService service;
  final ValueChanged<Routine> onStart;
  final VoidCallback onCreate;

  const LoopsScreen({
    super.key,
    required this.service,
    required this.onStart,
    required this.onCreate,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 20, 22, 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Movra',
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Move through your routine.',
                        style: TextStyle(
                          color: Color(0xFF7B7888),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton.filledTonal(
                  onPressed: onCreate,
                  icon: const Icon(Icons.add_rounded),
                ),
              ],
            ),
          ),
          Expanded(
            child: service.routines.isEmpty
                ? Center(
                    child: FilledButton.icon(
                      onPressed: onCreate,
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Create your first Loop'),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(18, 8, 18, 120),
                    itemCount: service.routines.length,
                    itemBuilder: (context, index) {
                      final routine = service.routines[index];
                      return RoutineRing(
                        routine: routine,
                        onTap: () => onStart(routine),
                        onFavorite: () =>
                            service.toggleFavorite(routine.id),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
