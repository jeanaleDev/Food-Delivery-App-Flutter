enum FoodCategory { burguers, salads, sides, desserts, drinks }

class Food {
  final String name;
  final String description;
  final String imageUrl;
  final double price;
  final FoodCategory category;
  List<Addon> availableAddons;

  Food({
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.category,
    required this.availableAddons,
  });
}

class Addon {
  String name;
  double price;

  Addon({required this.name, required this.price});
}
