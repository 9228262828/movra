import 'package:flutter/material.dart';
import '../models/models.dart';

class RoutineFormSheet extends StatefulWidget {
  const RoutineFormSheet({super.key});

  @override
  State<RoutineFormSheet> createState() => _RoutineFormSheetState();
}

class _RoutineFormSheetState extends State<RoutineFormSheet> {
  final formKey = GlobalKey<FormState>();
  String name = '';
  String subtitle = '';
  final List<_DraftStep> steps = [
    _DraftStep(title: '', minutes: 5),
  ];
  int colorValue = 0xFF5B67F1;

  void addStep() {
    setState(() => steps.add(_DraftStep(title: '', minutes: 5)));
  }

  void submit() {
    if (!(formKey.currentState?.validate() ?? false)) return;
    formKey.currentState!.save();

    final cleaned = steps.where((e) => e.title.trim().isNotEmpty).toList();
    if (cleaned.isEmpty) return;

    final now = DateTime.now();

    Navigator.pop(
      context,
      Routine(
        id: now.microsecondsSinceEpoch.toString(),
        name: name,
        subtitle: subtitle,
        colorValue: colorValue,
        createdAt: now,
        favorite: false,
        steps: List.generate(
          cleaned.length,
          (i) => RoutineStep(
            id: '${now.microsecondsSinceEpoch}-s$i',
            title: cleaned[i].title.trim(),
            seconds: cleaned[i].minutes * 60,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const colors = [
      0xFF5B67F1,
      0xFFFF7A59,
      0xFF24B8A6,
      0xFFFFB347,
      0xFFAA74F8,
    ];

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          8,
          20,
          MediaQuery.viewInsetsOf(context).bottom + 20,
        ),
        child: Form(
          key: formKey,
          child: ListView(
            shrinkWrap: true,
            children: [
              Text(
                'Build a Loop',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 18),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Routine name'),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Add a name' : null,
                onSaved: (v) => name = v!.trim(),
              ),
              const SizedBox(height: 12),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Short subtitle'),
                onSaved: (v) => subtitle = v?.trim() ?? '',
              ),
              const SizedBox(height: 16),
              Row(
                children: colors.map((value) {
                  final selected = value == colorValue;
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: GestureDetector(
                      onTap: () => setState(() => colorValue = value),
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(value),
                          border: Border.all(
                            color: selected ? Colors.black : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 22),
              Text(
                'Steps',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              ...List.generate(steps.length, (i) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          decoration: InputDecoration(
                            labelText: 'Step ${i + 1}',
                          ),
                          validator: i == 0
                              ? (v) => v == null || v.trim().isEmpty
                                  ? 'Add at least one step'
                                  : null
                              : null,
                          onChanged: (v) => steps[i].title = v,
                        ),
                      ),
                      const SizedBox(width: 10),
                      SizedBox(
                        width: 92,
                        child: DropdownButtonFormField<int>(
                          initialValue: steps[i].minutes,
                          items: const [1, 2, 3, 5, 10, 15, 20, 25, 30]
                              .map(
                                (m) => DropdownMenuItem(
                                  value: m,
                                  child: Text('${m}m'),
                                ),
                              )
                              .toList(),
                          onChanged: (v) =>
                              setState(() => steps[i].minutes = v ?? 5),
                        ),
                      ),
                    ],
                  ),
                );
              }),
              TextButton.icon(
                onPressed: addStep,
                icon: const Icon(Icons.add_rounded),
                label: const Text('Add step'),
              ),
              const SizedBox(height: 10),
              FilledButton(
                onPressed: submit,
                child: const Text('Create Loop'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DraftStep {
  String title;
  int minutes;

  _DraftStep({
    required this.title,
    required this.minutes,
  });
}
