import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:time_fixer/src/app.dart';

void main() {
  testWidgets('Time Fixer app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: TimeFixerApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Time Fixer'), findsOneWidget);
  });
}
