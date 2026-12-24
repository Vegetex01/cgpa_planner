import 'package:cgpa_planner/features/calculator/domain/gpa.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a carryover clears once the course is passed', () {
    const failed = Course(code: 'CSC 101', title: '', units: 3, ca: 10, exam: 10);
    const passed = Course(code: 'CSC101', title: '', units: 3, ca: 30, exam: 40);
    expect(carryovers(const [Semester('1', [failed])]), {'CSC101'});
    expect(carryovers(const [Semester('1', [failed]), Semester('2', [passed])]), isEmpty);
  });
}
