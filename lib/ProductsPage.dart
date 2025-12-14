import 'package:flutter/material.dart';
import 'package:products_app/details_page.dart';

TextEditingController cNameController = TextEditingController();
TextEditingController pNameController = TextEditingController();
TextEditingController quantityController = TextEditingController();
TextEditingController priceController = TextEditingController();

class Productspage extends StatefulWidget {
  const Productspage({super.key});

  @override
  State<Productspage> createState() => _ProductspageState();
}

class _ProductspageState extends State<Productspage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple[200],
        title: Text('Products App'),
      ),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text('Products', style: TextStyle(fontSize: 25)),

              //add product button
              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('add Product'),
                      content: SingleChildScrollView(
                        child: Column(
                          children: [
                            TextField(
                              controller: pNameController,
                              decoration: InputDecoration(labelText: 'name'),
                            ),
                            TextField(
                              controller: quantityController,
                              decoration: InputDecoration(
                                labelText: 'quantity',
                              ),
                            ),
                            TextField(
                              controller: priceController,
                              decoration: InputDecoration(labelText: 'price'),
                            ),
                          ],
                        ),
                      ),
                      actions: [
                        ElevatedButton(onPressed: () {}, child: Text('add')),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text('cancel'),
                        ),
                      ],
                    ),
                  );
                },
                child: Text('add product'),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 1,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    //view product details on tap
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => DetailsPage()),
                      );
                    },

                    //update product on long press
                    onLongPress: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('update Product'),
                          content: SingleChildScrollView(
                            child: Column(
                              children: [
                                TextField(
                                  controller: pNameController,
                                  decoration: InputDecoration(
                                    labelText: 'name',
                                  ),
                                ),
                                TextField(
                                  controller: quantityController,
                                  decoration: InputDecoration(
                                    labelText: 'quantity',
                                  ),
                                ),
                                TextField(
                                  controller: priceController,
                                  decoration: InputDecoration(
                                    labelText: 'price',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          actions: [
                            ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text('update'),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text('cancel'),
                            ),
                          ],
                        ),
                      );
                    },
                    tileColor: Colors.purple[100],
                    leading: Text('name'),
                    title: Text('quantity: '),
                    subtitle: Text('price: '),
                    trailing: IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.delete_forever),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      //delete all products button
      floatingActionButton: FloatingActionButton(
        tooltip: 'delete all',
        onPressed: () {},
        child: Icon(Icons.delete_sweep),
      ),
    );
  }
}
