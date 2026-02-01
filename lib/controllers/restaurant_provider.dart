import 'package:flutter/material.dart';
import 'package:projeto_fooddelivery/data/mocks/restaurant_mock.dart';
import 'package:projeto_fooddelivery/data/models/food.dart';

class RestaurantProvider extends ChangeNotifier {
  final List<Food> _menu = RestaurantMock.menu;

  List<Food> get menu => _menu;

  List<Food> getByCategory(FoodCategory category) {
    return _menu.where((food) => food.category == category).toList();
  }
}
