import 'package:projeto_fooddelivery/data/models/food.dart';

class RestaurantMock {
  static List<Food> get menu => [
    //  BURGERS
    Food(
      name: 'Classic Beef Burger',
      description: 'Juicy beef patty with cheddar cheese, lettuce and tomato',
      imageUrl: 'https://images.unsplash.com/photo-1550547660-d9450f859349',
      price: 12.99,
      category: FoodCategory.burguers,
      availableAddons: [
        Addon(name: 'Extra Cheese', price: 1.50),
        Addon(name: 'Bacon', price: 2.00),
        Addon(name: 'Double Patty', price: 3.50),
      ],
    ),
    Food(
      name: 'Chicken Burger',
      description: 'Grilled chicken breast with mayo and lettuce',
      imageUrl: 'https://images.unsplash.com/photo-1606755962773-d324e0a13086',
      price: 11.49,
      category: FoodCategory.burguers,
      availableAddons: [
        Addon(name: 'Cheddar Cheese', price: 1.50),
        Addon(name: 'Caramelized Onion', price: 1.20),
      ],
    ),
    Food(
      name: 'BBQ Bacon Burger',
      description: 'Beef burger with crispy bacon and BBQ sauce',
      imageUrl: 'https://images.unsplash.com/photo-1553979459-d2229ba7433b',
      price: 14.99,
      category: FoodCategory.burguers,
      availableAddons: [
        Addon(name: 'Onion Rings', price: 2.50),
        Addon(name: 'Extra Bacon', price: 2.00),
      ],
    ),
    Food(
      name: 'Veggie Burger',
      description: 'Plant-based patty with fresh vegetables',
      imageUrl: 'https://images.unsplash.com/photo-1520072959219-c595dc870360',
      price: 11.99,
      category: FoodCategory.burguers,
      availableAddons: [Addon(name: 'Vegan Cheese', price: 1.50)],
    ),
    Food(
      name: 'Spicy Burger',
      description: 'Beef burger with spicy sauce and jalapeños',
      imageUrl: 'https://images.unsplash.com/photo-1594007654729-407eedc4be65',
      price: 13.49,
      category: FoodCategory.burguers,
      availableAddons: [
        Addon(name: 'Extra Jalapeños', price: 1.00),
        Addon(name: 'Pepper Jack Cheese', price: 1.80),
      ],
    ),

    //  SALADS
    Food(
      name: 'Caesar Salad',
      description: 'Romaine lettuce with Caesar dressing and croutons',
      imageUrl: 'https://images.unsplash.com/photo-1550304943-4f24f54ddde9',
      price: 9.99,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(name: 'Grilled Chicken', price: 3.00),
        Addon(name: 'Parmesan Cheese', price: 1.50),
      ],
    ),
    Food(
      name: 'Greek Salad',
      description: 'Fresh salad with feta cheese, olives and tomatoes',
      imageUrl:
          'https://storage.googleapis.com/world-travel-guide/2024/08/Horiatiki-Salad-2.jpg',
      price: 9.49,
      category: FoodCategory.salads,
      availableAddons: [Addon(name: 'Extra Feta', price: 1.50)],
    ),

    Food(
      name: 'Quinoa Salad',
      description: 'Healthy quinoa with vegetables and olive oil',
      imageUrl: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd',
      price: 10.49,
      category: FoodCategory.salads,
      availableAddons: [Addon(name: 'Grilled Tofu', price: 2.50)],
    ),

    //  SIDES
    Food(
      name: 'French Fries',
      description: 'Crispy golden french fries',
      imageUrl: 'https://images.unsplash.com/photo-1541592106381-b31e9677c0e5',
      price: 4.99,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(name: 'Cheddar Sauce', price: 1.50),
        Addon(name: 'Bacon Bits', price: 2.00),
      ],
    ),
    Food(
      name: 'Onion Rings',
      description: 'Crispy breaded onion rings',
      imageUrl:
          'https://www.thespruceeats.com/thmb/jg9Yfq1j2RHTkiNcHbBgW1tKDdo=/4048x2696/filters:fill(auto,1)/fried-onion-rings-3056155-hero-01-a12d1993787b43f39c647465de0c9570.jpg',
      price: 5.49,
      category: FoodCategory.sides,
      availableAddons: [Addon(name: 'BBQ Sauce', price: 0.80)],
    ),

    //  DESSERTS
    Food(
      name: 'Chocolate Cake',
      description: 'Rich chocolate cake with creamy frosting',
      imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587',
      price: 6.99,
      category: FoodCategory.desserts,
      availableAddons: [Addon(name: 'Vanilla Ice Cream', price: 2.50)],
    ),
    Food(
      name: 'Cheesecake',
      description: 'Creamy cheesecake with strawberry topping',
      imageUrl: 'https://images.unsplash.com/photo-1562440499-64c9a111f713',
      price: 7.49,
      category: FoodCategory.desserts,
      availableAddons: [Addon(name: 'Extra Strawberry Sauce', price: 1.00)],
    ),
    Food(
      name: 'Brownie',
      description: 'Chocolate brownie with a soft center',
      imageUrl: 'https://images.unsplash.com/photo-1606313564200-e75d5e30476c',
      price: 5.99,
      category: FoodCategory.desserts,
      availableAddons: [Addon(name: 'Ice Cream Scoop', price: 2.50)],
    ),
    Food(
      name: 'Ice Cream',
      description: 'Vanilla ice cream',
      imageUrl:
          'https://www.tastingtable.com/img/gallery/12-grocery-store-brand-vanilla-ice-creams-ranked/intro-1713567749.jpg',
      price: 4.99,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(name: 'Chocolate Syrup', price: 1.00),
        Addon(name: 'Sprinkles', price: 0.80),
      ],
    ),

    //  DRINKS
    Food(
      name: 'Cola',
      description: 'Refreshing cold cola',
      imageUrl:
          'https://www.thedailymeal.com/img/gallery/the-inspiration-behind-the-shape-of-coca-colas-iconic-original-bottle/intro-1672949640.jpg',
      price: 2.99,
      category: FoodCategory.drinks,
      availableAddons: [],
    ),
    Food(
      name: 'Orange Juice',
      description: 'Freshly squeezed orange juice',
      imageUrl: 'https://images.unsplash.com/photo-1613478223719-2ab802602423',
      price: 3.99,
      category: FoodCategory.drinks,
      availableAddons: [],
    ),
    Food(
      name: 'Iced Tea',
      description: 'Cold iced tea with lemon',
      imageUrl: 'https://images.unsplash.com/photo-1556679343-c7306c1976bc',
      price: 3.49,
      category: FoodCategory.drinks,
      availableAddons: [Addon(name: 'Extra Lemon', price: 0.50)],
    ),
    Food(
      name: 'Milkshake',
      description: 'Vanilla milkshake',
      imageUrl: 'https://images.unsplash.com/photo-1572490122747-3968b75cc699',
      price: 5.99,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(name: 'Chocolate Flavor', price: 1.50),
        Addon(name: 'Whipped Cream', price: 1.00),
      ],
    ),
  ];

  //getttes
  // List<Food> get menu => _menu;

  //operations

  //add cart

  //remove cart

  //get total price of cart

  //get total number of items in cart

  //clear cart

  //helpers
}
