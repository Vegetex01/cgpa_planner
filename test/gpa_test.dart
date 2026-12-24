import 'package:cgpa_planner/features/calculator/domain/gpa.dart';
import 'package:flutter_test/flutter_test.dart';

Course c(String code, int units, double? score) =>
    Course(code: code, title: '', units: units, ca: score == null ? null : 0, exam: score);

void main() {
  test('grade boundaries', () {
    expect(c('A', 1, 70).grade()!.letter, 'A');
    expect(c('A', 1, 69).grade()!.letter, 'B');
    expect(c('A', 1, 39).grade()!.letter, 'F');
  });

  test('CGPA is weighted by units', () {
    final s = [Semester('1', [c('A', 4, 75)]), Semester('2', [c('B', 1, 0)])];
    expect(cgpa(s), 4.0);
  });

  test('repeat policies', () {
    final s = [Semester('1', [c('A', 2, 75)]), Semester('2', [c('A', 2, 50)])];
    expect(cgpa(s), 4.0);
    expect(cgpa(s, policy: RepeatPolicy.latest), 3.0);
    expect(cgpa(s, policy: RepeatPolicy.best), 5.0);
  });

  test('incomplete and invalid courses', () {
    expect(gpa([c('A', 3, null)]), isNull);
    expect(validateCourse(c('A', 0, 50), []), isNotNull);
    expect(validateCourse(c('A', 2, 101), []), isNotNull);
    expect(validateCourse(c('a', 2, 50), [c('A', 2, 50)]), isNotNull);
  });
}
