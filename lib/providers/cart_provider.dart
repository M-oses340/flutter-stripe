import 'package:flutter/material.dart';
import 'package:stripe_integration/models.dart';

class CartProvider extends ChangeNotifier {
  final List<Product> _catalog = const [
    Product(
      id: 'p1',
      name: 'Coffee Beans',
      description: 'Freshly roasted Arabica',
      price: 12.99,
    ),
    Product(
      id: 'p2',
      name: 'Headphones',
      description: 'Wireless over‑ear',
      price: 59.99,
    ),
    Product(
      id: 'p3',
      name: 'Sneakers',
      description: 'Everyday comfort',
      price: 79.50,
    ),
    Product(
      id: 'p4',
      name: 'Backpack',
      description: 'Water‑resistant',
      price: 42.00,
    ),
    Product(
      id: 'p5',
      name: 'Watch',
      description: 'Minimal analog',
      price: 99.00,
    ),
    Product(
      id: 'p6',
      name: 'Sunglasses',
      description: 'UV‑400 protection',
      price: 24.99,
    ),
    Product(
      id: 'p7',
      name: 'House Plant',
      description: 'Low‑maintenance',
      price: 18.75,
    ),
    Product(
      id: 'p8',
      name: 'Notebook',
      description: 'Dot‑grid A5',
      price: 6.90,
    ),
  ];

  List<Product> get products => List.unmodifiable(_catalog);

  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList(growable: false);

  int get totalItems =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      _items.values.fold(0.0, (sum, item) => sum + item.total);

  int quantityFor(String productId) => _items[productId]?.quantity ?? 0;

  bool contains(String productId) => _items.containsKey(productId);

  void addToCart(Product product) {
    final existing = _items[product.id];
    if (existing != null) {
      existing.quantity += 1;
    } else {
      _items[product.id] = CartItem(product: product, quantity: 1);
    }
    notifyListeners();
  }

  void decrement(String productId) {
    final existing = _items[productId];
    if (existing == null) return;
    if (existing.quantity > 1) {
      existing.quantity -= 1;
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    if (_items.remove(productId) != null) {
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
