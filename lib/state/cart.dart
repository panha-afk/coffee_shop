import 'package:flutter/foundation.dart';

import '../models/product.dart';

class Cart extends ChangeNotifier {
  final Map<Product, int> _items = {};

  Map<Product, int> get items => Map.unmodifiable(_items);

  int get count => _items.values.fold(0, (sum, qty) => sum + qty);

  int get totalCents => _items.entries
      .fold(0, (sum, e) => sum + e.key.priceCents * e.value);

  void add(Product product) {
    _items.update(product, (qty) => qty + 1, ifAbsent: () => 1);
    notifyListeners();
  }

  void remove(Product product) {
    final qty = _items[product];
    if (qty == null) return;
    if (qty > 1) {
      _items[product] = qty - 1;
    } else {
      _items.remove(product);
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
