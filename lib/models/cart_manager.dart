import '../models/product_models.dart';

class CartManager {
  static final CartManager instance = CartManager._internal();
  factory CartManager() => instance;
  CartManager._internal();

  
  final List<CartItem> _items = [];
  List<CartItem> get items => _items;

  void addItem(CartItem item) {
    _items.add(item);
  }

  void removeItem(int index) {
    _items.removeAt(index);
  }
}