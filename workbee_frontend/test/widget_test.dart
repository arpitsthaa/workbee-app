import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workbee_frontend/main.dart';

void main() {
  testWidgets('WorkBee app opens', (tester) async {
    await tester.pumpWidget(const WorkBeeApp());
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
