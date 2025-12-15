import 'package:flutter/material.dart';
import 'package:products_app/product.dart';

class DetailsPage extends StatelessWidget {
  final Product product;

  const DetailsPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple[200],
        title: const Text('Product details:'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Id: ${product.id}', style: const TextStyle(fontSize: 18)),
            Text('Name: ${product.name}',
                style: const TextStyle(fontSize: 18)),
            Text('Quantity: ${product.quantity}',
                style: const TextStyle(fontSize: 18)),
            Text('Price: ${product.price}',
                style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
