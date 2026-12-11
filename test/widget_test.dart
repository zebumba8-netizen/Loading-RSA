import 'package:flutter_test/flutter_test.dart';
import 'package:l1/main.dart';

void main() {
  testWidgets('Load + Water Detector shows both buttons',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('⚡ CHECK MY POWER'), findsOneWidget);
    expect(find.text('💧 CHECK MY WATER'), findsOneWidget);
    expect(find.text('Pretoria Edition - Built with AI'), findsOneWidget);
  });
}