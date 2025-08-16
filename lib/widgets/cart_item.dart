import 'package:flutter/material.dart';
import '../models/cart_model.dart';

class CartItemWidget extends StatelessWidget {
  final Cart item;

  const CartItemWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        leading: Image.network(
          item.product.image,
          width: 50,
          fit: BoxFit.cover,
        ),
        title: Text(item.product.title),
        subtitle: Text("Quantity: ${item.quantity}"),
        trailing: Text(
          "\$${(item.product.price * item.quantity).toStringAsFixed(2)}",
        ),
      ),
    );
  }
}
