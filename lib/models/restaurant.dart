import 'menu_item.dart';


class Restaurant {
  const Restaurant({
    required this.name,
    required this.category,
    required this.rating,
    required this.deliveryTime,
    required this.menu,
  });

  final String name;
  final String category;
  final String rating;
  final String deliveryTime;
  final List<MenuItem> menu;
}