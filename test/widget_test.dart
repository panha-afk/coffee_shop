import 'package:coffee_shop/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('adding a drink shows it in the cart', (tester) async {
    await tester.pumpWidget(const CoffeeShopApp());

    await tester.tap(find.byKey(const Key('add-esp')));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();

    expect(find.text('អេសប្រេសូ'), findsOneWidget);
    expect(find.text(r'កម្ម៉ង់ $1.50'), findsOneWidget);
  });
}
