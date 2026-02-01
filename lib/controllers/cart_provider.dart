import 'package:flutter/material.dart';
import 'package:projeto_fooddelivery/data/models/cart_item.dart';
import 'package:projeto_fooddelivery/data/models/food.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  double get totalPrice {
    return _items.fold(0, (sum, item) => sum + item.totalPrice);
  }

  void addToCart(Food food, List<Addon> selectedAddons) {
    final index = _items.indexWhere(
      (item) =>
          item.food == food &&
          _compareAddons(item.selectedAddons, selectedAddons),
    );
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(food: food, selectedAddons: selectedAddons));
    }
    notifyListeners();
  }

  void removeCart(CartItem item) {
    _items.remove(item);
    notifyListeners();
  }

  void decrementCart(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(item);
    }
    notifyListeners();
  }

  void incrementCart(CartItem item) {
    item.quantity++;
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  bool _compareAddons(List<Addon> a, List<Addon> b) {
    if (a.length != b.length) return false;

    for (final addon in a) {
      if (!b.any(
        (baddon) => baddon.name == addon.name && baddon.price == addon.price,
      )) {
        return false;
      }
    }
    return true;
  }
}
