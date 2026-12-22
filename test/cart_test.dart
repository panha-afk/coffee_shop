import 'package:coffee_shop/models/product.dart';
import 'package:coffee_shop/state/cart.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const latte =
      Product(id: 'lat', name: 'Latte', category: 'Hot', priceCents: 225);

  test('adds, removes and totals', () {
    final cart = Cart()
      ..add(latte)
      ..add(latte);
    expect(cart.count, 2);
    expect(cart.totalCents, 450);

    cart.remove(latte);
    expect(cart.totalCents, 225);

    cart.remove(latte);
    expect(cart.items, isEmpty);
  });

  test('formats price', () {
    expect(formatPrice(225), r'$2.25');
  });
}
