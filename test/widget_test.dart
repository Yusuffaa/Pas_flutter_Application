import 'package:flutter_test/flutter_test.dart';
import 'package:pas_flutter/main.dart';

void main() {
  testWidgets('Login page renders properly', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Halaman Login'), findsOneWidget);
    expect(find.text('Username'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
