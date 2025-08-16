import 'package:shopping_app/models/product_model.dart';

class Cart {
  final Product product;
  int quantity;

  Cart({required this.product, this.quantity = 1});
  double get totalPrice => product.price * quantity;
}
