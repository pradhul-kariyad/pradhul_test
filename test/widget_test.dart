import 'package:flutter_test/flutter_test.dart';
import 'package:pradhul_test/main.dart';

void main() {
  testWidgets('LoginScreen renders welcome text', (WidgetTester tester) async {
    await tester.pumpWidget(const TotalXApp(skipPreload: true));
    await tester.pumpAndSettle();

    expect(find.text('Login or create an Account'), findsOneWidget);
    expect(find.text('Welcome'), findsOneWidget);
    expect(find.text('TOTAL-X'), findsOneWidget);
  });
}
