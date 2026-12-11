import 'package:flutter_test/flutter_test.dart';
import 'package:city_watch/main.dart';

void main() {
  testWidgets('City Watch dashboard shows saved places',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('MY PLACES - DASHBOARD'), findsOneWidget);
    expect(find.textContaining('Hatfield'), findsAtLeastNWidgets(1));
    expect(find.text('ADD A PLACE'), findsOneWidget);
    expect(find.text('+ ADD'), findsOneWidget);
  });
}