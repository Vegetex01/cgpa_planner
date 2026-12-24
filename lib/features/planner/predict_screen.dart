import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../calculator/application/records.dart';
import 'prediction.dart';

class PredictScreen extends ConsumerStatefulWidget {
  const PredictScreen({super.key});

  @override
  ConsumerState<PredictScreen> createState() => _PredictScreenState();
}

class _PredictScreenState extends ConsumerState<PredictScreen> {
  int remaining = 0;
  double? what;

  @override
  Widget build(BuildContext context) {
    final scale = ref.watch(scaleProvider);
    final now = Standing.of(ref.watch(recordsProvider), ref.watch(policyProvider), scale);
    final target = ref.watch(planProvider).target;
    final top = scale.first.points;
    final current = now.units == 0 ? top / 2 : now.quality / now.units;
    final average = min(what ?? current, top);

    Widget line(String label, double value) =>
        ListTile(title: Text(label), trailing: Text(value.toStringAsFixed(2)));

    String need() {
      if (target == null) return 'Set a target CGPA on the Planner tab.';
      final r = now.required(target, remaining);
      if (r > top) return '$target is out of reach with $remaining units.';
      if (r <= 0) return 'You stay at or above $target whatever you score.';
      return 'You need an average GPA of at least ${r.toStringAsFixed(2)} to reach $target.';
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Predict CGPA')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        TextField(
          decoration: const InputDecoration(labelText: 'Credit units left before graduation'),
          keyboardType: TextInputType.number,
          onChanged: (v) => setState(() => remaining = int.tryParse(v) ?? 0),
        ),
        const SizedBox(height: 16),
        if (remaining <= 0)
          const Text('Enter your remaining units to see predictions.')
        else ...[
          Text(need()),
          line('Highest possible CGPA', now.finish(remaining, top)),
          line('Conservative (GPA 0.5 lower)', now.finish(remaining, max(current - 0.5, 0))),
          line('Expected (same as now)', now.finish(remaining, current)),
          line('Excellent (GPA 0.5 higher)', now.finish(remaining, min(current + 0.5, top))),
          const SizedBox(height: 16),
          Text('What if I average ${average.toStringAsFixed(1)}?'),
          Slider(value: average, max: top, onChanged: (v) => setState(() => what = v)),
          line('Graduation CGPA', now.finish(remaining, average)),
          const Text('Estimates only. They treat remaining units as new courses, '
              'and are not guaranteed results.'),
        ],
      ]),
    );
  }
}
