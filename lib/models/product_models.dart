class CartItem {
  final String name;
  final double price;
  final String image;
  int quantity;

  CartItem({
    required this.name,
    required this.price,
    required this.image,
    this.quantity = 1,
  });
}
class Product {
  final String title;
  final String price;
  final String imageUrl;
  final String description; 
  final bool isFavorite;

  Product({
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.description,
    this.isFavorite = false,
  });
}