import 'package:cgpa_planner/core/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('opens the calculator from Home and adds a semester', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: CgpaApp()));
    await tester.tap(find.text('Manage courses'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add semester'));
    await tester.pump();
    expect(find.text('Semester 1'), findsOneWidget);
  });
}
