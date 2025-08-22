import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:univagas/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verificações de contador (caso você ainda tenha um contador no app).
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Simula toque no ícone '+' (se existir).
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verifica se o contador foi incrementado.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
