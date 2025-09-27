// product_model.dart
class Product {
  final String name;
  final double price;
  final String imageUrl; // <-- Adicione esta linha

  Product({
    required this.name,
    required this.price,
    required this.imageUrl, // <-- E esta linha
  });
}