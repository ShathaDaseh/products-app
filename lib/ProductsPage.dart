// ignore: file_names
import 'package:flutter/material.dart';
import 'package:products_app/details_page.dart';
import 'package:products_app/product.dart';

class Productspage extends StatefulWidget {
  const Productspage({super.key});

  @override
  State<Productspage> createState() => _ProductspageState();
}

class _ProductspageState extends State<Productspage> {
  final List<Product> _products = [];
  int _nextId = 1;

  void _openProductDialog({Product? product}) {
    final nameController = TextEditingController(text: product?.name ?? '');
    final quantityController =
        TextEditingController(text: product?.quantity.toString() ?? '');
    final priceController =
        TextEditingController(text: product?.price.toString() ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(product == null ? 'Product Info' : 'Product Info'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(labelText: 'product name'),
              ),
              TextField(
                controller: quantityController,
                decoration: InputDecoration(labelText: 'quantity'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: priceController,
                decoration: InputDecoration(labelText: 'price'),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
              ),
            ],
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              final name = nameController.text.trim();
              final quantity = int.tryParse(quantityController.text);
              final price = double.tryParse(priceController.text);

              if (name.isEmpty || quantity == null || price == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please fill all fields')),
                );
                return;
              }

              setState(() {
                if (product == null) {
                  _products.add(
                    Product(
                      id: _nextId++,
                      name: name,
                      quantity: quantity,
                      price: price,
                    ),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$name added')),
                  );
                } else {
                  product.name = name;
                  product.quantity = quantity;
                  product.price = price;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${product.name} updated')),
                  );
                }
              });

              Navigator.pop(context);
            },
            child: Text(product == null ? 'add' : 'update'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('cancel'),
          ),
        ],
      ),
    );
  }

  void _deleteProduct(Product product) {
    setState(() {
      _products.remove(product);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product.name} deleted')),
    );
  }

  void _deleteAllProducts() {
    if (_products.isEmpty) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete all products?'),
        content: const Text('This cannot be undone.'),
        actions: [
          ElevatedButton(
            onPressed: () {
              setState(() => _products.clear());
              Navigator.pop(context);
            },
            child: const Text('delete'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('cancel'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple[200],
        title: const Text('Products App'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Products:', style: TextStyle(fontSize: 24)),
                ElevatedButton(
                  onPressed: () => _openProductDialog(),
                  child: const Text('add Product'),
                ),
              ],
            ),
          ),
          if (_products.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text('No products found'),
            )
          else
            Expanded(
              child: ListView.builder(
                itemCount: _products.length,
                itemBuilder: (context, index) {
                  final product = _products[index];
                  return Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    child: Material(
                      color: Colors.purple[200],
                      borderRadius: BorderRadius.circular(6),
                      child: ListTile(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  DetailsPage(product: product),
                            ),
                          );
                        },
                        onLongPress: () => _openProductDialog(product: product),
                        leading: Text(
                          'P${product.id}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        title: Text('Quantity ${product.quantity}'),
                        subtitle: Text('Price ${product.price}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_forever),
                          onPressed: () => _deleteProduct(product),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'delete all',
        onPressed: _deleteAllProducts,
        child: const Icon(Icons.delete_sweep),
      ),
    );
  }
}
