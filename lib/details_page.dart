import 'package:flutter/material.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple[200],
        title: Text('Product details'),
      ),
      body: Column(
        children: [
          ListTile(
            leading: Text('ID', style: TextStyle(fontSize: 20)),
            title: Text('id', style: TextStyle(fontSize: 18)),
          ),
          ListTile(
            leading: Text('Name', style: TextStyle(fontSize: 20)),
            title: Text('name', style: TextStyle(fontSize: 18)),
          ),
          ListTile(
            leading: Text('Price', style: TextStyle(fontSize: 20)),
            title: Text('price', style: TextStyle(fontSize: 18)),
          ),
          ListTile(
            leading: Text('Quantity', style: TextStyle(fontSize: 20)),
            title: Text('quantity', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }
}
