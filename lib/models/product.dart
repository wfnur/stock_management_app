class Product {
  final int? id;
  final String name;
  final int quantity;
  final double price;
  final DateTime date;
  final String type; // 'purchase' or 'sale'

  Product({
    this.id,
    required this.name,
    required this.quantity,
    required this.price,
    required this.date,
    required this.type,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'price': price,
      'date': date.toIso8601String(),
      'type': type,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      quantity: map['quantity'],
      price: map['price'],
      date: DateTime.parse(map['date']),
      type: map['type'],
    );
  }
} 