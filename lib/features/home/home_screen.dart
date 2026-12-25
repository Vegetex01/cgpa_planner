import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../calculator/application/records.dart';
import '../calculator/domain/gpa.dart';
import '../reports/report_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key, required this.onOpenCalculator});
  final VoidCallback onOpenCalculator;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final semesters = ref.watch(recordsProvider);
    final scale = ref.watch(scaleProvider);
    final total = cgpa(semesters, policy: ref.watch(policyProvider), scale: scale);
    // Each passed course counts once, however many times it was taken.
    final passed = <String, int>{
      for (final s in semesters)
        for (final c in s.courses)
          if ((c.grade(scale)?.points ?? 0) > 0) c.key: c.units,
    };
    final latest = semesters.where((s) => gpa(s.courses, scale) != null).lastOrNull;

    Widget stat(String label, String value) => Card(
          child: ListTile(
            title: Text(label),
            trailing: Text(value, style: Theme.of(context).textTheme.headlineSmall),
          ),
        );

    return Scaffold(
      appBar: AppBar(title: const Text('Home'), actions: [
        TextButton(
          onPressed: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => const ReportScreen())),
          child: const Text('PDF report'),
        ),
      ]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        stat('CGPA', total?.toStringAsFixed(2) ?? '–'),
        stat('Units passed', '${passed.values.fold(0, (a, b) => a + b)}'),
        stat('Semesters', '${semesters.length}'),
        if (latest != null)
          stat('${latest.name} GPA', gpa(latest.courses, scale)!.toStringAsFixed(2)),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: onOpenCalculator,
          icon: const Icon(Icons.calculate_outlined),
          label: const Text('Manage courses'),
        ),
      ]),
    );
  }
}
