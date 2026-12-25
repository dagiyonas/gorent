import 'package:flutter_test/flutter_test.dart';
import 'package:gorent/app.dart';

void main() {
  testWidgets('GoRent launches on the home page', (tester) async {
    await tester.pumpWidget(const GoRentApp());
    expect(find.text('Find your perfect\nrental car'), findsOneWidget);
    expect(find.text('Browse'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
