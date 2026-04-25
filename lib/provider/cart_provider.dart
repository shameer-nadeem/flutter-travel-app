import 'package:flutter/material.dart';
import '../models/product_model.dart';

class CartProvider extends ChangeNotifier {


  final Map<Product, int> _cartItems = {};

  Map<Product, int> get cartItems => _cartItems;


  void addToCart(Product product) {
    if (_cartItems.containsKey(product)) {
      _cartItems[product] = _cartItems[product]! + 1;
    } else {
      _cartItems[product] = 1;
    }
    notifyListeners();
  }


  void removeFromCart(Product product) {
    _cartItems.remove(product);
    notifyListeners();
  }


  void increase(Product product) {
    _cartItems[product] = _cartItems[product]! + 1;
    notifyListeners();
  }


  void decrease(Product product) {
    if (_cartItems[product] == 1) {
      _cartItems.remove(product);
    } else {
      _cartItems[product] = _cartItems[product]! - 1;
    }
    notifyListeners();
  }


  double get totalPrice {
    double total = 0;
    _cartItems.forEach((product, qty) {
      total += product.price * qty;
    });
    return total;
  }


  int get itemCount => _cartItems.length;
}