import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../application/records.dart';
import '../domain/gpa.dart';
import 'courses_screen.dart';

String show(double? v) => v?.toStringAsFixed(2) ?? '–';

Future<bool> confirm(BuildContext context, String what) async =>
    await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text('Delete $what?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Delete')),
        ],
      ),
    ) ??
    false;

class CalculatorScreen extends ConsumerWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final semesters = ref.watch(recordsProvider);
    final records = ref.read(recordsProvider.notifier);
    final scale = ref.watch(scaleProvider);
    final total = cgpa(semesters, policy: ref.watch(policyProvider), scale: scale);
    final years = yearlyGpa(semesters, scale);

    return Scaffold(
      appBar: AppBar(title: const Text('Calculator'), actions: [
        IconButton(
          tooltip: 'Search courses',
          icon: const Icon(Icons.search),
          onPressed: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => const CoursesScreen())),
        ),
      ]),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => records.addSemester('Semester ${semesters.length + 1}'),
        icon: const Icon(Icons.add),
        label: const Text('Add semester'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        children: [
          Text('CGPA ${show(total)}', style: Theme.of(context).textTheme.displaySmall),
          if (semesters.isEmpty) const Text('Add a semester to start entering courses.'),
          for (final (y, value) in years.indexed) Text('Year ${y + 1} GPA ${show(value)}'),
          for (final (s, semester) in semesters.indexed)
            Card(
              child: Column(children: [
                ListTile(
                  title: Text(semester.name),
                  subtitle: Text('GPA ${show(gpa(semester.courses, scale))} · '
                      '${semester.courses.fold(0, (n, c) => n + c.units)} units'),
                  trailing: IconButton(
                    tooltip: 'Delete semester',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () async {
                      if (await confirm(context, semester.name)) records.removeSemester(s);
                    },
                  ),
                ),
                for (final (i, c) in semester.courses.indexed)
                  ListTile(
                    title: Text('${c.code}  ${c.title}'),
                    subtitle: Text('${c.units} units · ${c.total ?? 'awaiting result'} '
                        '${c.grade(scale)?.letter ?? ''}'),
                    onTap: () => edit(context, records, s, semester, i),
                    trailing: IconButton(
                      tooltip: 'Delete course',
                      icon: const Icon(Icons.close),
                      onPressed: () async {
                        if (await confirm(context, c.code)) {
                          records.setCourses(s, [...semester.courses]..removeAt(i));
                        }
                      },
                    ),
                  ),
                TextButton(
                  onPressed: () => edit(context, records, s, semester, null),
                  child: const Text('Add course'),
                ),
              ]),
            ),
        ],
      ),
    );
  }

  Future<void> edit(BuildContext context, Records records, int s, Semester semester, int? i) async {
    final old = i == null ? null : semester.courses[i];
    final values = <String, String>{
      'Course code': old?.code ?? '',
      'Course title': old?.title ?? '',
      'Credit units': old?.units.toString() ?? '',
      'CA score': old?.ca?.toString() ?? '',
      'Exam score': old?.exam?.toString() ?? '',
    };
    String? error;
    var elective = old?.elective ?? false;
    final course = await showDialog<Course>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(old == null ? 'Add course' : 'Edit course'),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              for (final k in values.keys)
                TextFormField(
                  initialValue: values[k],
                  decoration: InputDecoration(labelText: k),
                  onChanged: (v) => values[k] = v.trim(),
                ),
              SwitchListTile(
                title: const Text('Elective'),
                value: elective,
                onChanged: (v) => setState(() => elective = v),
              ),
              if (error != null)
                Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            FilledButton(
              onPressed: () {
                final ca = values['CA score']!, exam = values['Exam score']!;
                final c = Course(
                  code: values['Course code']!.toUpperCase(),
                  title: values['Course title']!,
                  units: int.tryParse(values['Credit units']!) ?? 0,
                  ca: double.tryParse(ca),
                  exam: double.tryParse(exam),
                  elective: elective,
                );
                final bad = (ca.isNotEmpty && c.ca == null) || (exam.isNotEmpty && c.exam == null);
                final others = [...semester.courses];
                if (i != null) others.removeAt(i);
                final message = bad ? 'Scores must be numbers' : validateCourse(c, others);
                if (message != null) {
                  setState(() => error = message);
                } else {
                  Navigator.pop(context, c);
                }
              },
              child: const Text('Save course'),
            ),
          ],
        ),
      ),
    );
    if (course == null) return;
    final list = [...semester.courses];
    i == null ? list.add(course) : list[i] = course;
    records.setCourses(s, list);
  }
}
