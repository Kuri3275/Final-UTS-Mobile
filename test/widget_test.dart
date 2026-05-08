import 'package:coffe_app/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows coffee shop flow entry', (tester) async {
    await tester.pumpWidget(const CoffeeApp());

    expect(find.text('Brew Corner'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('Kopi enak, flow cepat'), findsOneWidget);
    expect(find.text('Best seller'), findsOneWidget);
  });
}
