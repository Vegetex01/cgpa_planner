import 'package:cgpa_planner/features/calculator/domain/gpa.dart';
import 'package:cgpa_planner/features/planner/plan.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('projection weights planned units with real results', () {
    const actual = [
      Semester('1', [Course(code: 'A', title: '', units: 2, ca: 30, exam: 45)]),
    ];
    expect(projectedCgpa(actual, const [PlannedCourse(1, 'B', 2, 'C')]), 4.0);
  });
}
