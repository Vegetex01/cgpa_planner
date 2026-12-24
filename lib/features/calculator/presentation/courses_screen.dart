import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../application/records.dart';
import '../domain/gpa.dart';

class CoursesScreen extends ConsumerStatefulWidget {
  const CoursesScreen({super.key});

  @override
  ConsumerState<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends ConsumerState<CoursesScreen> {
  String query = '';
  String status = 'All';
  String type = 'All types';
  int semester = -1;

  Widget pick<T>(T value, Map<T, String> options, ValueChanged<T> onPick) => DropdownButton<T>(
        value: value,
        items: [
          for (final e in options.entries) DropdownMenuItem(value: e.key, child: Text(e.value)),
        ],
        onChanged: (v) => setState(() => onPick(v as T)),
      );

  @override
  Widget build(BuildContext context) {
    final semesters = ref.watch(recordsProvider);
    final scale = ref.watch(scaleProvider);
    final owing = carryovers(semesters, scale);
    final q = query.replaceAll(' ', '').toUpperCase();

    bool matches(Course c) {
      final g = c.grade(scale);
      return (c.key.contains(q) || c.title.replaceAll(' ', '').toUpperCase().contains(q)) &&
          (type == 'All types' || c.elective == (type == 'Elective')) &&
          switch (status) {
            'Passed' => (g?.points ?? 0) > 0,
            'Carryover' => owing.contains(c.key),
            'Awaiting' => g == null,
            _ => true,
          };
    }

    final found = [
      for (final (i, s) in semesters.indexed)
        if (semester == -1 || semester == i)
          for (final c in s.courses)
            if (matches(c)) (s, c),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Courses')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        TextField(
          decoration: const InputDecoration(
              labelText: 'Search by code or title', prefixIcon: Icon(Icons.search)),
          onChanged: (v) => setState(() => query = v),
        ),
        Wrap(spacing: 16, children: [
          pick(status, {for (final v in ['All', 'Passed', 'Carryover', 'Awaiting']) v: v},
              (v) => status = v),
          pick(type, {for (final v in ['All types', 'Compulsory', 'Elective']) v: v},
              (v) => type = v),
          pick(semester, {
            -1: 'All semesters',
            for (final (i, s) in semesters.indexed) i: s.name,
          }, (v) => semester = v),
        ]),
        if (found.isEmpty) const Text('No courses match.'),
        for (final (s, c) in found)
          ListTile(
            title: Text('${c.code}  ${c.title}'),
            subtitle: Text('${s.name} · ${c.units} units · '
                '${c.elective ? 'Elective' : 'Compulsory'}'),
            trailing: Text(c.grade(scale)?.letter ?? 'Awaiting'),
          ),
      ]),
    );
  }
}
