import 'package:flutter/material.dart';
import '../model.dart';

class CartProvider with ChangeNotifier {
  final Map<ProductModel, int> _items = {};
  final List<ProductModel> _favorites = [];

  Map<ProductModel, int> get items => Map.unmodifiable(_items);
  List<ProductModel> get favorites => List.unmodifiable(_favorites);

  int get itemCount => _items.length;
  
  int get totalQuantity {
    return _items.values.fold(0, (sum, quantity) => sum + quantity);
  }

  double get totalPrice {
    return _items.entries.fold(0.0, (sum, entry) {
      return sum + (double.parse(entry.key.price) * entry.value);
    });
  }

  bool isInCart(ProductModel product) => _items.containsKey(product);
  bool isFavorite(ProductModel product) => _favorites.contains(product);

  void addToCart(ProductModel product) {
    if (_items.containsKey(product)) {
      _items[product] = _items[product]! + 1;
    } else {
      _items[product] = 1;
    }
    notifyListeners();
  }

  void removeFromCart(ProductModel product) {
    if (_items.containsKey(product)) {
      if (_items[product]! > 1) {
        _items[product] = _items[product]! - 1;
      } else {
        _items.remove(product);
      }
      notifyListeners();
    }
  }

  void deleteFromCart(ProductModel product) {
    _items.remove(product);
    notifyListeners();
  }

  void toggleFavorite(ProductModel product) {
    if (_favorites.contains(product)) {
      _favorites.remove(product);
    } else {
      _favorites.add(product);
    }
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  int getQuantity(ProductModel product) {
    return _items[product] ?? 0;
  }
}