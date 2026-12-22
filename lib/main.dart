import 'package:flutter/material.dart';

import 'screens/menu_screen.dart';
import 'state/cart.dart';

void main() => runApp(const CoffeeShopApp());

class CoffeeShopApp extends StatefulWidget {
  const CoffeeShopApp({super.key});

  @override
  State<CoffeeShopApp> createState() => _CoffeeShopAppState();
}

class _CoffeeShopAppState extends State<CoffeeShopApp> {
  final Cart _cart = Cart();

  @override
  void dispose() {
    _cart.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ហាងកាហ្វេ',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF6F4E37)),
      home: MenuScreen(cart: _cart),
    );
  }
}
