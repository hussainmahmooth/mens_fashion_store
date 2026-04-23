import 'package:flutter_test/flutter_test.dart';
import 'package:mens_fashion_store/main.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MahmouthApp());
    expect(find.byType(MahmouthApp), findsOneWidget);
  });
}
