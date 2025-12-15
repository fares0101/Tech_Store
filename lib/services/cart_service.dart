import 'package:flutter/foundation.dart';
import '../model.dart';

class CartService extends ChangeNotifier {
  List<ProductModel> _cartItems = [];
  Map<ProductModel, int> _quantities = {};
  List<ProductModel> _favorites = [];

  List<ProductModel> get cartItems => _cartItems;
  Map<ProductModel, int> get quantities => _quantities;
  List<ProductModel> get favorites => _favorites;

  int get cartItemCount => _cartItems.length;
  
  double get totalPrice {
    double total = 0;
    _quantities.forEach((product, quantity) {
      total += double.parse(product.price) * quantity;
    });
    return total;
  }

  void addToCart(ProductModel product, {int quantity = 1}) {
    if (_cartItems.contains(product)) {
      _quantities[product] = (_quantities[product] ?? 0) + quantity;
    } else {
      _cartItems.add(product);
      _quantities[product] = quantity;
    }
    notifyListeners();
  }

  void removeFromCart(ProductModel product) {
    _cartItems.remove(product);
    _quantities.remove(product);
    notifyListeners();
  }

  void updateQuantity(ProductModel product, int quantity) {
    if (quantity <= 0) {
      removeFromCart(product);
    } else {
      _quantities[product] = quantity;
      notifyListeners();
    }
  }

  void clearCart() {
    _cartItems.clear();
    _quantities.clear();
    notifyListeners();
  }

  bool isInCart(ProductModel product) {
    return _cartItems.contains(product);
  }

  int getQuantity(ProductModel product) {
    return _quantities[product] ?? 0;
  }

  void toggleFavorite(ProductModel product) {
    if (_favorites.contains(product)) {
      _favorites.remove(product);
    } else {
      _favorites.add(product);
    }
    notifyListeners();
  }

  bool isFavorite(ProductModel product) {
    return _favorites.contains(product);
  }
}