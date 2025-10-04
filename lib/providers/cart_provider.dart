import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/service.dart';


class CartProvider with ChangeNotifier {
  final Map<String, CartItem> _items = {};


  List<CartItem> get items => _items.values.toList();
  double get total => _items.values.fold(0.0, (sum, item) => sum + item.totalPrice);


  void addToCart(Service service, List<ServiceOption> selectedOptions) {
    final id = '${service.id}-${DateTime.now().millisecondsSinceEpoch}';
    _items[id] = CartItem(id: id, service: service, selectedOptions: selectedOptions);
    notifyListeners();
  }


  void removeFromCart(String id) {
    _items.remove(id);
    notifyListeners();
  }


  void clear() {
    _items.clear();
    notifyListeners();
  }
}