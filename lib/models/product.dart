class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.priceCents,
  });

  final String id;
  final String name;
  final String category;

  /// តម្លៃគិតជាសេន ដើម្បីជៀសវាងកំហុសលេខទសភាគ។
  final int priceCents;
}

String formatPrice(int cents) => '\$${(cents / 100).toStringAsFixed(2)}';
