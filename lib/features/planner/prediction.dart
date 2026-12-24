import '../calculator/domain/gpa.dart';

class Standing {
  const Standing(this.units, this.quality);
  final int units;
  final double quality;

  factory Standing.of(List<Semester> semesters,
      [RepeatPolicy policy = RepeatPolicy.countAll, List<GradeBand> scale = fivePointScale]) {
    var units = 0;
    var quality = 0.0;
    for (final c in countedCourses(semesters.expand((s) => s.courses), policy, scale)) {
      units += c.units;
      quality += c.units * c.grade(scale)!.points;
    }
    return Standing(units, quality);
  }

  /// CGPA after [remaining] new units at an average of [average].
  double finish(int remaining, double average) =>
      (quality + remaining * average) / (units + remaining);

  /// Average needed over [remaining] new units to reach [target].
  double required(double target, int remaining) =>
      (target * (units + remaining) - quality) / remaining;
}
