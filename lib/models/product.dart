class Product {
  final int? id;
  final String name, category, image;
  final double price;
  final bool favorite;
  const Product({this.id, required this.name, required this.category, required this.price, required this.image, this.favorite = false});

  Map<String, Object?> toMap() => {'id': id, 'name': name, 'category': category, 'price': price, 'image': image, 'favorite': favorite ? 1 : 0};

  factory Product.fromMap(Map<String, Object?> m) => Product(
      id: m['id'] as int, name: m['name'] as String, category: m['category'] as String,
      price: (m['price'] as num).toDouble(), image: m['image'] as String, favorite: m['favorite'] == 1);
}
