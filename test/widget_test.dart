import 'package:flutter_test/flutter_test.dart';
import 'package:gorent/app.dart';

void main() {
  testWidgets('GoRent launches on the home page', (tester) async {
    await tester.pumpWidget(const GoRentApp());
    expect(find.text('Drive your next adventure'), findsOneWidget);
    expect(find.text('Browse'), findsOneWidget);
  });
}
