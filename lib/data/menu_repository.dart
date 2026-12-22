import '../models/product.dart';

/// ទិន្នន័យសាកល្បង។ ប្តូរជា API ពិតនៅពេលមាន backend។
class MenuRepository {
  const MenuRepository();

  List<Product> fetchMenu() => const [
        Product(id: 'esp', name: 'អេសប្រេសូ', category: 'កាហ្វេក្តៅ', priceCents: 150),
        Product(id: 'lat', name: 'ឡាតេ', category: 'កាហ្វេក្តៅ', priceCents: 225),
        Product(id: 'ice', name: 'កាហ្វេទឹកដោះគោទឹកកក', category: 'ត្រជាក់', priceCents: 175),
        Product(id: 'ame', name: 'អាមេរិកាណូទឹកកក', category: 'ត្រជាក់', priceCents: 160),
        Product(id: 'cro', name: 'នំក្រួសង់', category: 'នំ', priceCents: 200),
      ];
}
