import 'package:flutter_test/flutter_test.dart';
import 'package:gorent/app.dart';
import 'package:flutter/material.dart';
import 'package:gorent/navigation/app_routes.dart';
import 'package:gorent/screens/home/home_screen.dart';

void main() {
  testWidgets('GoRent launches on the home page', (tester) async {
    await tester.pumpWidget(const GoRentApp());
    expect(find.text('Find your perfect\nrental car'), findsOneWidget);
    expect(find.text('Browse'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Empty featured cars can open Browse', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: const HomeScreen(featuredCars: []),
      routes: {AppRoutes.browse: (_) => const Scaffold(body: Text('Browse destination'))},
    ));
    await tester.scrollUntilVisible(find.text('No featured cars yet'), 400);
    await tester.ensureVisible(find.text('Browse cars'));
    await tester.tap(find.text('Browse cars'));
    await tester.pumpAndSettle();
    expect(find.text('Browse destination'), findsOneWidget);
  });
}
