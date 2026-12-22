import 'package:flutter/material.dart';

import '../data/menu_repository.dart';
import '../models/product.dart';
import '../state/cart.dart';
import 'cart_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key, required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    final menu = const MenuRepository().fetchMenu();
    final categories = menu.map((p) => p.category).toSet().toList();

    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('ហាងកាហ្វេ'),
          actions: [
            ListenableBuilder(
              listenable: cart,
              builder: (context, _) => IconButton(
                tooltip: 'កន្ត្រក',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => CartScreen(cart: cart),
                  ),
                ),
                icon: Badge(
                  isLabelVisible: cart.count > 0,
                  label: Text('${cart.count}'),
                  child: const Icon(Icons.shopping_cart),
                ),
              ),
            ),
          ],
          bottom: TabBar(tabs: [for (final c in categories) Tab(text: c)]),
        ),
        body: TabBarView(
          children: [
            for (final category in categories)
              ListView(
                children: [
                  for (final p in menu.where((p) => p.category == category))
                    ListTile(
                      leading: const Icon(Icons.local_cafe),
                      title: Text(p.name),
                      subtitle: Text(formatPrice(p.priceCents)),
                      trailing: IconButton(
                        key: Key('add-${p.id}'),
                        tooltip: 'បន្ថែម',
                        icon: const Icon(Icons.add_circle),
                        onPressed: () => cart.add(p),
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
