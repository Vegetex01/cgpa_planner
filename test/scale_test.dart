import 'package:cgpa_planner/features/calculator/domain/gpa.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('default scale is valid, a gap at zero is not', () {
    expect(validateScale(fivePointScale), isNull);
    expect(validateScale(const [GradeBand(40, 'P', 1)]), isNotNull);
  });
}
