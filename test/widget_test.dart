import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app_tech_on/main.dart';

void main() {
  testWidgets('TechOn app renders bottom navigation', (WidgetTester tester) async {
    await tester.pumpWidget(const TechOnApp());
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Inicio'), findsOneWidget);
    expect(find.text('Técnicos'), findsOneWidget);
  });
}
