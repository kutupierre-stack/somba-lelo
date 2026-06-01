import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:somba_lelo_mobile/app.dart';

void main() {
  testWidgets('SombaLeloApp se construit sans erreur', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: SombaLeloApp()),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
