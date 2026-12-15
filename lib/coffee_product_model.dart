class CoffeeProduct {
  final String name;
  final String weight;
  final String roastLevel;
  final List<String> tastingNotes;
  final double price;
  final String imageAsset;

  const CoffeeProduct({
    required this.name,
    required this.weight,
    required this.roastLevel,
    required this.tastingNotes,
    required this.price,
    required this.imageAsset,
  });

  static const List<CoffeeProduct> coffeeProducts = [
    CoffeeProduct(
      name: 'Obsidian Reserve',
      weight: '250G',
      roastLevel: 'Dark Roast',
      tastingNotes: ['Dark Chocolate', 'Hazelnut', 'Toffee'],
      price: 22.00,
      imageAsset: 'assets/ObsidianReserve.png',
    ),
    CoffeeProduct(
      name: 'Caramel Estate',
      weight: '500G',
      roastLevel: 'Medium',
      tastingNotes: ['Hazelnut', 'Toffee'],
      price: 38.00,
      imageAsset: 'assets/CaramelEstate.png',
    ),
    CoffeeProduct(
      name: 'Midnight Geisha',
      weight: '250G',
      roastLevel: 'Light-Med',
      tastingNotes: ['Bergamot', 'Cacao'],
      price: 28.00,
      imageAsset: 'assets/MidnightGeisha.png',
    ),
    CoffeeProduct(
      name: 'Velvet Bourbon',
      weight: '500G',
      roastLevel: 'Espresso',
      tastingNotes: ['Molasses', 'Almond'],
      price: 36.00,
      imageAsset: 'assets/VelvetBourbon.png',
    ),
  ];
}
