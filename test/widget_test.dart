import 'package:flutter_test/flutter_test.dart';
import 'package:moshtag/main.dart';

void main() {
  testWidgets('يفتح تطبيق متجر السيف بنجاح', (WidgetTester tester) async {
    await tester.pumpWidget(const AlsaifStoreApp());

    expect(find.text('تسوق حسب الفئة'), findsOneWidget);
  });
}
