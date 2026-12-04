import 'package:flutter_test/flutter_test.dart';
import 'package:warung_suka_suka/main.dart';

void main() {
  testWidgets('Warung Suka Suka smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const WarungSukaSukaApp());
    expect(find.byType(WarungSukaSukaApp), findsOneWidget);
  });
}