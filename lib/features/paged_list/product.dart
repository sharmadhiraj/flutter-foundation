class Product {
  const Product({
    required this.title,
    required this.category,
    required this.price,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      title: json["title"] as String,
      category: json["category"] as String,
      price: (json["price"] as num).toDouble(),
    );
  }

  static List<Product> parseList(dynamic list) {
    return [
      for (final json in list as List<dynamic>)
        Product.fromJson(json as Map<String, dynamic>),
    ];
  }

  final String title;
  final String category;
  final double price;
}
