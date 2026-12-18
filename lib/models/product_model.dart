class ProductModel {
  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.createdBy,
    required this.createdAt,
  });

  final String id;
  final String name;
  final double price;
  final String description;
  final String createdBy;
  final String createdAt;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'description': description,
      'createdBy': createdBy,
      'createdAt': createdAt,
    };
  }

  factory ProductModel.fromMap(Map<dynamic, dynamic> map) {
    return ProductModel(
      id: (map['id'] ?? '') as String,
      name: (map['name'] ?? '') as String,
      price: double.tryParse('${map['price'] ?? 0}') ?? 0,
      description: (map['description'] ?? '') as String,
      createdBy: (map['createdBy'] ?? '') as String,
      createdAt: (map['createdAt'] ?? '') as String,
    );
  }
}
