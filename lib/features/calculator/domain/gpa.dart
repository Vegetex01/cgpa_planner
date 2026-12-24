class GradeBand {
  const GradeBand(this.min, this.letter, this.points);
  final double min;
  final String letter;
  final double points;
}

/// Bands are ordered from highest to lowest minimum score.
const fivePointScale = [
  GradeBand(70, 'A', 5),
  GradeBand(60, 'B', 4),
  GradeBand(50, 'C', 3),
  GradeBand(45, 'D', 2),
  GradeBand(40, 'E', 1),
  GradeBand(0, 'F', 0),
];

class Course {
  const Course({required this.code, required this.title, required this.units, this.ca, this.exam, this.elective = false});
  final bool elective;
  final String code;
  final String title;
  final int units;
  final double? ca;
  final double? exam;

  /// Null while a result is incomplete.
  double? get total => ca == null || exam == null ? null : ca! + exam!;
  String get key => code.replaceAll(' ', '').toUpperCase();

  GradeBand? grade([List<GradeBand> scale = fivePointScale]) {
    final t = total;
    return t == null ? null : scale.firstWhere((b) => t >= b.min);
  }
}

class Semester {
  const Semester(this.name, [this.courses = const []]);
  final String name;
  final List<Course> courses;
}

/// How a course taken more than once counts. Check your school's rule.
enum RepeatPolicy { countAll, latest, best }

/// Weighted GPA: total quality points / total units. Ungraded courses are skipped.
double? gpa(Iterable<Course> courses, [List<GradeBand> scale = fivePointScale]) {
  var units = 0;
  var quality = 0.0;
  for (final c in courses) {
    final g = c.grade(scale);
    if (g == null) continue;
    units += c.units;
    quality += c.units * g.points;
  }
  return units == 0 ? null : quality / units;
}

/// [semesters] must be in chronological order.
double? cgpa(List<Semester> semesters,
    {RepeatPolicy policy = RepeatPolicy.countAll, List<GradeBand> scale = fivePointScale}) {
  final all = semesters.expand((s) => s.courses).where((c) => c.total != null);
  return gpa(countedCourses(all, policy, scale), scale);
}

/// The graded courses that count under [policy].
Iterable<Course> countedCourses(Iterable<Course> courses,
    [RepeatPolicy policy = RepeatPolicy.countAll, List<GradeBand> scale = fivePointScale]) {
  final all = courses.where((c) => c.total != null);
  if (policy == RepeatPolicy.countAll) return all;
  final kept = <String, Course>{};
  for (final c in all) {
    final old = kept[c.key];
    if (old == null ||
        policy == RepeatPolicy.latest ||
        c.grade(scale)!.points >= old.grade(scale)!.points) {
      kept[c.key] = c;
    }
  }
  return kept.values;
}

/// Returns an error message, or null if the course is valid.
String? validateCourse(Course c, Iterable<Course> others) {
  if (c.key.isEmpty) return 'Enter a course code';
  if (c.units <= 0) return 'Credit units must be above zero';
  final ca = c.ca ?? 0, exam = c.exam ?? 0;
  if (ca < 0 || exam < 0 || ca + exam > 100) return 'Scores must total between 0 and 100';
  if (others.any((o) => o.key == c.key)) return '${c.code} is already in this semester';
  return null;
}

/// GPA per academic year, taking two semesters as one year.
List<double?> yearlyGpa(List<Semester> semesters, [List<GradeBand> scale = fivePointScale]) => [
      for (var i = 0; i < semesters.length; i += 2)
        gpa(semesters.skip(i).take(2).expand((s) => s.courses), scale),
    ];

/// Returns an error message, or null if the scale is usable.
String? validateScale(List<GradeBand> scale) {
  if (scale.isEmpty) return 'Add at least one grade';
  final letters = <String>{};
  for (final (i, b) in scale.indexed) {
    if (b.letter.isEmpty || !letters.add(b.letter)) return 'Grade letters must be filled in and unique';
    if (b.min < 0 || b.min > 100 || b.points < 0) return 'Check the scores and points';
    if (i > 0 && b.min >= scale[i - 1].min) return 'Minimum scores must go from high to low';
    if (i > 0 && b.points > scale[i - 1].points) return 'A lower grade cannot earn more points';
  }
  return scale.last.min == 0 ? null : 'The lowest grade must start at 0';
}

/// Keys of courses that were failed and have not been passed in any attempt.
Set<String> carryovers(List<Semester> semesters, [List<GradeBand> scale = fivePointScale]) {
  final failed = <String>{}, passed = <String>{};
  for (final c in semesters.expand((s) => s.courses)) {
    final g = c.grade(scale);
    if (g != null) (g.points > 0 ? passed : failed).add(c.key);
  }
  return failed.difference(passed);
}
