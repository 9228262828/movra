import 'package:flutter/material.dart';
import '../services/routine_service.dart';

class HistoryScreen extends StatelessWidget {
  final RoutineService service;

  const HistoryScreen({
    super.key,
    required this.service,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 20, 22, 14),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'History',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
            ),
          ),
          Expanded(
            child: service.runs.isEmpty
                ? const Center(
                    child: Text('Completed routines will appear here.'),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(18, 0, 18, 120),
                    itemCount: service.runs.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final run = service.runs[index];
                      final duration =
                          run.finishedAt.difference(run.startedAt).inMinutes;

                      return Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: Color(0xFFEFF0FF),
                              child: Icon(
                                Icons.check_rounded,
                                color: Color(0xFF5B67F1),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    run.routineName,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  Text(
                                    '${run.completedSteps} steps • $duration min',
                                    style: const TextStyle(
                                      color: Color(0xFF817E8D),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '${run.finishedAt.day}/${run.finishedAt.month}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF9A98A8),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
