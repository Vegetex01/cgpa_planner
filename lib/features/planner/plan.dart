import '../calculator/domain/gpa.dart';

class PlannedCourse {
  const PlannedCourse(this.term, this.code, this.units, this.letter);
  final int term;
  final String code;
  final int units;
  final String letter;
}

class Plan {
  const Plan({this.target, this.courses = const []});
  final double? target;
  final List<PlannedCourse> courses;
}

/// CGPA if the planned grades are achieved. Unknown letters are ignored.
double? projectedCgpa(List<Semester> actual, List<PlannedCourse> planned,
    {RepeatPolicy policy = RepeatPolicy.countAll, List<GradeBand> scale = fivePointScale}) {
  final courses = <Course>[];
  for (final p in [...planned]..sort((a, b) => a.term.compareTo(b.term))) {
    final band = scale.where((b) => b.letter == p.letter).firstOrNull;
    if (band != null) {
      courses.add(Course(code: p.code, title: '', units: p.units, ca: 0, exam: band.min));
    }
  }
  return cgpa([...actual, Semester('Plan', courses)], policy: policy, scale: scale);
}
