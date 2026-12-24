import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/gpa.dart';

final recordsProvider = NotifierProvider<Records, List<Semester>>(Records.new);
final policyProvider = StateProvider((_) => RepeatPolicy.countAll);

/// Held in memory until the Drift database arrives in phase 2.
class Records extends Notifier<List<Semester>> {
  @override
  List<Semester> build() => const [];

  void addSemester(String name) => state = [...state, Semester(name)];

  void removeSemester(int s) => state = [...state]..removeAt(s);

  void setCourses(int s, List<Course> courses) =>
      state = [...state]..[s] = Semester(state[s].name, courses);
}
