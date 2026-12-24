import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../application/records.dart';
import '../domain/gpa.dart';

class ScaleScreen extends ConsumerStatefulWidget {
  const ScaleScreen({super.key});

  @override
  ConsumerState<ScaleScreen> createState() => _ScaleScreenState();
}

class _ScaleScreenState extends ConsumerState<ScaleScreen> {
  static const labels = ['Grade', 'Min score', 'Points'];
  late List<List<String>> rows = toRows(ref.read(scaleProvider));
  String? error;

  List<List<String>> toRows(List<GradeBand> scale) =>
      [for (final b in scale) [b.letter, '${b.min}', '${b.points}']];

  void save() {
    final scale = [
      for (final r in rows)
        GradeBand(double.tryParse(r[1]) ?? -1, r[0].toUpperCase(), double.tryParse(r[2]) ?? -1),
    ];
    final message = validateScale(scale);
    if (message != null) {
      setState(() => error = message);
      return;
    }
    ref.read(scaleProvider.notifier).state = scale;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Grading scale')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          for (final r in rows)
            Row(key: ObjectKey(r), children: [
              for (var i = 0; i < 3; i++)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: TextFormField(
                      initialValue: r[i],
                      decoration: InputDecoration(labelText: labels[i]),
                      onChanged: (v) => r[i] = v.trim(),
                    ),
                  ),
                ),
              IconButton(
                tooltip: 'Remove grade',
                icon: const Icon(Icons.close),
                onPressed: () => setState(() => rows.remove(r)),
              ),
            ]),
          if (error != null)
            Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          TextButton(
              onPressed: () => setState(() => rows.add(['', '', ''])),
              child: const Text('Add grade')),
          TextButton(
              onPressed: () => setState(() => rows = toRows(fivePointScale)),
              child: const Text('Restore 5-point default')),
          FilledButton(onPressed: save, child: const Text('Save scale')),
        ]),
      );
}
