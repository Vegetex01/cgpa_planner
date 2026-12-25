class StudyTask {
  const StudyTask(this.title, this.course, this.due, this.priority, [this.done = false]);
  final String title;
  final String course;
  final DateTime due;

  /// 0 low, 1 medium, 2 high.
  final int priority;
  final bool done;

  StudyTask toggled() => StudyTask(title, course, due, priority, !done);
}
