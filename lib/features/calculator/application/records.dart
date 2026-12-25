import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/database.dart';
import '../../planner/plan.dart';
import '../../tasks/reminders.dart';
import '../../tasks/task.dart';
import '../domain/gpa.dart';

/// Null means nothing is saved (used by widget tests).
final databaseProvider = Provider<AppDatabase?>((_) => null);
final initialRecordsProvider = Provider<List<Semester>>((_) => const []);
final initialPolicyProvider = Provider((_) => RepeatPolicy.countAll);

final initialScaleProvider = Provider<List<GradeBand>>((_) => fivePointScale);

final scaleProvider = StateProvider<List<GradeBand>>((ref) {
  ref.listenSelf((previous, next) {
    if (previous != null) ref.read(databaseProvider)?.saveScale(next);
  });
  return ref.read(initialScaleProvider);
});

final initialPlanProvider = Provider((_) => const Plan());

final planProvider = StateProvider<Plan>((ref) {
  ref.listenSelf((previous, next) {
    if (previous != null) ref.read(databaseProvider)?.savePlan(next);
  });
  return ref.read(initialPlanProvider);
});

final initialTasksProvider = Provider<List<StudyTask>>((_) => const []);

final tasksProvider = StateProvider<List<StudyTask>>((ref) {
  ref.listenSelf((previous, next) {
    final db = ref.read(databaseProvider);
    if (previous != null && db != null) {
      db.saveTasks(next);
      Reminders.sync(next);
    }
  });
  return ref.read(initialTasksProvider);
});

final recordsProvider = NotifierProvider<Records, List<Semester>>(Records.new);

final policyProvider = StateProvider<RepeatPolicy>((ref) {
  ref.listenSelf((previous, next) {
    if (previous != null) ref.read(databaseProvider)?.savePolicy(next);
  });
  return ref.read(initialPolicyProvider);
});

class Records extends Notifier<List<Semester>> {
  @override
  List<Semester> build() {
    ref.listenSelf((previous, next) {
      if (previous != null) ref.read(databaseProvider)?.save(next);
    });
    return ref.read(initialRecordsProvider);
  }

  void addSemester(String name) => state = [...state, Semester(name)];

  void removeSemester(int s) => state = [...state]..removeAt(s);

  void setCourses(int s, List<Course> courses) =>
      state = [...state]..[s] = Semester(state[s].name, courses);
}
