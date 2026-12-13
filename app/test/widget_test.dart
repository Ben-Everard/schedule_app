import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_house/main.dart';

void main() {
  testWidgets('Today screen renders a loading state before data arrives',
      (tester) async {
    await tester.pumpWidget(const ProviderScope(child: LocalHouseApp()));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
