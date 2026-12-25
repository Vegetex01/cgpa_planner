import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../calculator/application/records.dart';
import 'plan.dart';
import 'predict_screen.dart';
import '../tasks/tasks_screen.dart';

class PlannerScreen extends ConsumerStatefulWidget {
  const PlannerScreen({super.key});

  @override
  ConsumerState<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends ConsumerState<PlannerScreen> {
  Future<void> addCourse() async {
    final scale = ref.read(scaleProvider);
    var code = '', units = '', term = '1', letter = scale.first.letter;
    String? error;
    final course = await showDialog<PlannedCourse>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setLocal) => AlertDialog(
          title: const Text('Plan a course'),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              TextFormField(
                  initialValue: term,
                  decoration: const InputDecoration(labelText: 'Future semester (1 = next)'),
                  onChanged: (v) => term = v.trim()),
              TextFormField(
                  decoration: const InputDecoration(labelText: 'Course code'),
                  onChanged: (v) => code = v.trim().toUpperCase()),
              TextFormField(
                  decoration: const InputDecoration(labelText: 'Credit units'),
                  onChanged: (v) => units = v.trim()),
              DropdownButton<String>(
                value: letter,
                items: [
                  for (final b in scale)
                    DropdownMenuItem(value: b.letter, child: Text('Expected ${b.letter}')),
                ],
                onChanged: (v) => setLocal(() => letter = v!),
              ),
              if (error != null)
                Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            FilledButton(
              onPressed: () {
                final t = int.tryParse(term) ?? 0, u = int.tryParse(units) ?? 0;
                if (code.isEmpty || t < 1 || u < 1) {
                  setLocal(() => error = 'Fill in every field with valid values');
                } else {
                  Navigator.pop(context, PlannedCourse(t, code, u, letter));
                }
              },
              child: const Text('Save course'),
            ),
          ],
        ),
      ),
    );
    if (course == null) return;
    final plan = ref.read(planProvider);
    ref.read(planProvider.notifier).state =
        Plan(target: plan.target, courses: [...plan.courses, course]);
  }

  @override
  Widget build(BuildContext context) {
    final plan = ref.watch(planProvider);
    final projected = projectedCgpa(ref.watch(recordsProvider), plan.courses,
        policy: ref.watch(policyProvider), scale: ref.watch(scaleProvider));
    final target = plan.target;
    final sorted = [...plan.courses]..sort((a, b) => a.term.compareTo(b.term));

    return Scaffold(
      appBar: AppBar(title: const Text('Planner'), actions: [
        TextButton(
          onPressed: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => const PredictScreen())),
          child: const Text('Predict'),
        ),
        TextButton(
          onPressed: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => const TasksScreen())),
          child: const Text('Tasks'),
        ),
      ]),
      floatingActionButton: FloatingActionButton.extended(
          heroTag: 'plan',
          onPressed: addCourse,
          icon: const Icon(Icons.add),
          label: const Text('Plan course')),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 16, 16, 96), children: [
        TextFormField(
          initialValue: target?.toString() ?? '',
          decoration: const InputDecoration(labelText: 'Target CGPA'),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: (v) => ref.read(planProvider.notifier).state =
              Plan(target: double.tryParse(v), courses: ref.read(planProvider).courses),
        ),
        const SizedBox(height: 16),
        Text('Projected CGPA ${projected?.toStringAsFixed(2) ?? '–'}',
            style: Theme.of(context).textTheme.headlineMedium),
        if (target != null && projected != null)
          Text(projected >= target
              ? 'This plan reaches your target.'
              : 'This plan is ${(target - projected).toStringAsFixed(2)} below your target.'),
        const Text('An estimate based on expected grades, not a guarantee.'),
        for (final c in sorted)
          ListTile(
            title: Text(c.code),
            subtitle: Text('Semester +${c.term} · ${c.units} units · expected ${c.letter}'),
            trailing: IconButton(
              tooltip: 'Remove from plan',
              icon: const Icon(Icons.close),
              onPressed: () => ref.read(planProvider.notifier).state = Plan(
                  target: plan.target, courses: [...plan.courses]..remove(c)),
            ),
          ),
      ]),
    );
  }
}
