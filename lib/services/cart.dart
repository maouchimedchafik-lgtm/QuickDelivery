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
}

final cart = Cart();