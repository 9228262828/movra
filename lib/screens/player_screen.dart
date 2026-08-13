import 'dart:async';
import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/routine_service.dart';

class PlayerScreen extends StatefulWidget {
  final RoutineService service;
  final Routine routine;

  const PlayerScreen({
    super.key,
    required this.service,
    required this.routine,
  });

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  Timer? timer;
  int stepIndex = 0;
  late int secondsLeft;
  late DateTime startedAt;
  bool running = true;

  RoutineStep get currentStep => widget.routine.steps[stepIndex];

  @override
  void initState() {
    super.initState();
    startedAt = DateTime.now();
    secondsLeft = currentStep.seconds;
    timer = Timer.periodic(const Duration(seconds: 1), (_) => tick());
  }

  void tick() {
    if (!mounted || !running) return;

    if (secondsLeft > 1) {
      setState(() => secondsLeft--);
      return;
    }

    nextStep();
  }

  Future<void> nextStep() async {
    if (stepIndex < widget.routine.steps.length - 1) {
      setState(() {
        stepIndex++;
        secondsLeft = currentStep.seconds;
      });
      return;
    }

    timer?.cancel();

    final finishedAt = DateTime.now();
    await widget.service.addRun(
      RoutineRun(
        id: finishedAt.microsecondsSinceEpoch.toString(),
        routineId: widget.routine.id,
        routineName: widget.routine.name,
        startedAt: startedAt,
        finishedAt: finishedAt,
        completedSteps: widget.routine.steps.length,
      ),
    );

    if (!mounted) return;

    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Loop complete'),
        content: Text('${widget.routine.name} is done. Nice move.'),
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Finish'),
          ),
        ],
      ),
    );
  }

  void togglePause() {
    setState(() => running = !running);
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = 1 - (secondsLeft / currentStep.seconds);
    final color = Color(widget.routine.colorValue);
    final next = stepIndex < widget.routine.steps.length - 1
        ? widget.routine.steps[stepIndex + 1]
        : null;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 24),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded),
                  ),
                  const Spacer(),
                  Text(
                    '${stepIndex + 1} / ${widget.routine.steps.length}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF858292),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                widget.routine.name.toUpperCase(),
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.7,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                currentStep.title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 34),
              SizedBox(
                width: 270,
                height: 270,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox.expand(
                      child: CircularProgressIndicator(
                        value: progress.clamp(0.0, 1.0),
                        strokeWidth: 18,
                        backgroundColor: color.withValues(alpha: .10),
                        color: color,
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${(secondsLeft ~/ 60).toString().padLeft(2, '0')}:'
                          '${(secondsLeft % 60).toString().padLeft(2, '0')}',
                          style:
                              Theme.of(context).textTheme.displayMedium?.copyWith(
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -2,
                                  ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          running ? 'KEEP MOVING' : 'PAUSED',
                          style: const TextStyle(
                            color: Color(0xFF8B8796),
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Spacer(),
              if (next != null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'NEXT',
                        style: TextStyle(
                          color: Color(0xFF9A98A8),
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.4,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        next.title,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: togglePause,
                      icon: Icon(
                        running
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                      ),
                      label: Text(running ? 'Pause' : 'Resume'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: nextStep,
                      icon: const Icon(Icons.skip_next_rounded),
                      label: const Text('Next'),
                      style: FilledButton.styleFrom(
                        backgroundColor: color,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
