import 'package:cgpa_planner/features/planner/prediction.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('required and projected GPA agree', () {
    const now = Standing(10, 40);
    expect(now.required(4.5, 10), 5.0);
    expect(now.finish(10, 5), 4.5);
  });
}
