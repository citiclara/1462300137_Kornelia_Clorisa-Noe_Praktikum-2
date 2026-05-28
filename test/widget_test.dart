import 'package:flutter_test/flutter_test.dart';
import 'package:tugas_praktikum_2/main.dart';

void main() {
  testWidgets('TravelGo app loads successfully',
          (WidgetTester tester) async {

        await tester.pumpWidget(const TravelGoApp());

        expect(find.text('Home'), findsOneWidget);
        expect(find.text('Room'), findsOneWidget);
        expect(find.text('Profile'), findsOneWidget);
      });
}
