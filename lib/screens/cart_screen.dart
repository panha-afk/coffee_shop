import 'package:flutter/material.dart';

import '../models/product.dart';
import '../state/cart.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key, required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('កន្ត្រករបស់អ្នក')),
      body: ListenableBuilder(
        listenable: cart,
        builder: (context, _) {
          if (cart.count == 0) {
            return const Center(child: Text('កន្ត្រកទទេ'));
          }
          return Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    for (final e in cart.items.entries)
                      ListTile(
                        title: Text(e.key.name),
                        subtitle: Text(formatPrice(e.key.priceCents * e.value)),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove),
                              onPressed: () => cart.remove(e.key),
                            ),
                            Text('${e.value}'),
                            IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: () => cart.add(e.key),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: FilledButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('ការកម្ម៉ង់ជោគជ័យ (សាកល្បង)')),
                      );
                      cart.clear();
                    },
                    child: Text('កម្ម៉ង់ ${formatPrice(cart.totalCents)}'),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
