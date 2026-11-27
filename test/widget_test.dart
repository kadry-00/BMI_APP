import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_bmi/app.dart';

void main() {
  testWidgets('splash opens the BMI calculator', (tester) async {
    await tester.pumpWidget(const BmiApp());

    expect(find.text('BMI'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Find your\nbalance.'), findsOneWidget);
    expect(find.text('Calculate my BMI'), findsOneWidget);
  });

  testWidgets('calculates BMI from the selected measurements', (tester) async {
    await tester.pumpWidget(const BmiApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Increase weight'));
    await tester.pump();
    await tester.ensureVisible(find.text('Calculate my BMI'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Calculate my BMI'));
    await tester.pumpAndSettle();

    expect(find.text('22.8'), findsOneWidget);
    expect(find.text('In a healthy range'), findsOneWidget);
  });
}
