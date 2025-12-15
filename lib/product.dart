class Product {
  final int id;
  String name;
  int quantity;
  double price;

  Product({
    required this.id,
    required this.name,
    required this.quantity,
    required this.price,
  });

  @override
  String toString() {
    return 'id: $id\nname: $name\nquantity: $quantity\nprice: $price';
  }
}
