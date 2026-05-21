class Product {
  final int id;
  final String name;
  final String image;
  final double price;

  // 1. Constructor thường
  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });

  // 2. Constructor const (dùng khi muốn tạo hằng số compile-time)
  const Product.constant({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });

  // 3. Factory constructor — map từ JSON về Product
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      image: json['image'] as String,
      price: (json['price'] as num).toDouble(),
    );
  }

  // Chuyển Product thành JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'price': price,
    };
  }

  // copyWith — tạo bản sao với một số trường thay đổi (dùng trong Edit)
  Product copyWith({
    int? id,
    String? name,
    String? image,
    double? price,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      price: price ?? this.price,
    );
  }

  @override
  String toString() {
    return 'ID: $id | Tên: $name | Ảnh: $image | Giá: ${price.toStringAsFixed(0)}đ';
  }
}