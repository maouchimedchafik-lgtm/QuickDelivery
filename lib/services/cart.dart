import 'package:flutter/foundation.dart';

import '../models/menu_item.dart';

class Cart extends ChangeNotifier {
  final Map<MenuItem, int> _quantities = {};

  Map<MenuItem, int> get quantities => Map.unmodifiable(_quantities);

  void add(MenuItem item, int quantity) {
    _quantities.update(
      item,
      (currentQuantity) => currentQuantity + quantity,
      ifAbsent: () => quantity,
    );
    notifyListeners();
  }

  void setQuantity(MenuItem item, int quantity) {
    if (!_quantities.containsKey(item) || quantity < 1) {
      return;
    }

    _quantities[item] = quantity;
    notifyListeners();
  }
  void remove(MenuItem item) {
  if (_quantities.remove(item) != null) {
    notifyListeners();
  }
}
void clear() {
  _quantities.clear();
  notifyListeners();
}
}

final cart = Cart();