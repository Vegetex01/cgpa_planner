import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../calculator/application/records.dart';
import 'task.dart';

const priorities = ['Low', 'Medium', 'High'];

class TasksScreen extends ConsumerWidget {
  const TasksScreen({super.key});

  Future<void> add(BuildContext context, WidgetRef ref) async {
    var title = '', course = '', priority = 1;
    var due = DateTime.now();
    final task = await showDialog<StudyTask>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('New task'),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              TextField(
                  decoration: const InputDecoration(labelText: 'Task, assignment or exam'),
                  onChanged: (v) => setState(() => title = v.trim())),
              TextField(
                  decoration: const InputDecoration(labelText: 'Course code (optional)'),
                  onChanged: (v) => course = v.trim().toUpperCase()),
              TextButton(
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: due,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2040),
                  );
                  if (picked != null) setState(() => due = picked);
                },
                child: Text('Due ${due.day}/${due.month}/${due.year}'),
              ),
              DropdownButton<int>(
                value: priority,
                items: [
                  for (final (i, p) in priorities.indexed)
                    DropdownMenuItem(value: i, child: Text('$p priority')),
                ],
                onChanged: (v) => setState(() => priority = v!),
              ),
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            FilledButton(
              onPressed: title.isEmpty
                  ? null
                  : () => Navigator.pop(context, StudyTask(title, course, due, priority)),
              child: const Text('Save task'),
            ),
          ],
        ),
      ),
    );
    if (task != null) ref.read(tasksProvider.notifier).state = [...ref.read(tasksProvider), task];
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = [...ref.watch(tasksProvider)]..sort((a, b) => a.due.compareTo(b.due));
    final today = DateUtils.dateOnly(DateTime.now());
    void update(List<StudyTask> next) => ref.read(tasksProvider.notifier).state = next;

    return Scaffold(
      appBar: AppBar(title: const Text('Tasks')),
      floatingActionButton: FloatingActionButton(
          tooltip: 'Add task', onPressed: () => add(context, ref), child: const Icon(Icons.add)),
      body: ListView(padding: const EdgeInsets.only(bottom: 96), children: [
        if (tasks.isEmpty)
          const ListTile(title: Text('No tasks yet.'))
        else
          ListTile(title: Text('${tasks.where((t) => t.done).length} of ${tasks.length} done')),
        for (final t in tasks)
          CheckboxListTile(
            value: t.done,
            onChanged: (_) =>
                update([for (final x in ref.read(tasksProvider)) x == t ? x.toggled() : x]),
            title: Text(t.title),
            subtitle: Text('${t.course} ${t.due.day}/${t.due.month}/${t.due.year} · '
                '${priorities[t.priority]}'
                '${!t.done && t.due.isBefore(today) ? ' · Overdue' : ''}'),
            secondary: IconButton(
              tooltip: 'Delete task',
              icon: const Icon(Icons.delete_outline),
              onPressed: () => update([...ref.read(tasksProvider)]..remove(t)),
            ),
          ),
      ]),
    );
  }
}
