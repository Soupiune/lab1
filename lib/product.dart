// ============================================================
// product.dart
// Lab 1: Xây dựng lớp Product
// ============================================================

class Product {
  // ===== THUỘC TÍNH =====
  int id;
  String name;
  String image;
  double price;

  // ===== CONSTRUCTOR =====
  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });

  // ===== DANH SÁCH TĨNH =====
  static List<Product> products = [
    Product(id: 1, name: 'Áo thun', image: 'ao_thun.jpg', price: 150000),
    Product(id: 2, name: 'Quần jeans', image: 'quan_jeans.jpg', price: 350000),
    Product(id: 3, name: 'Giày sneaker', image: 'giay.jpg', price: 500000),
    Product(id: 4, name: 'Mũ lưỡi trai', image: 'mu.jpg', price: 120000),
    Product(id: 5, name: 'Túi xách', image: 'tui.jpg', price: 280000),
  ];

  // ===== toString() =====
  // Chuẩn Dart: dùng print(product) sẽ tự gọi hàm này
  @override
  String toString() {
    return 'ID: $id | Tên: $name | Ảnh: $image | Giá: ${price.toStringAsFixed(0)}đ';
  }

  // ===== HIỂN THỊ 1 sản phẩm =====
  void display() {
    print(toString());
  }

  // ===== HIỂN THỊ TOÀN BỘ danh sách =====
  static void displayAll() {
    print('─' * 50);
    print('           DANH SÁCH SẢN PHẨM');
    print('─' * 50);
    if (products.isEmpty) {
      print('  (Danh sách trống)');
    } else {
      for (var p in products) {
        p.display();
      }
    }
    print('─' * 50);
  }

  // ===== THÊM sản phẩm =====
  static void addProduct(Product newProduct) {
    // Kiểm tra trùng ID
    bool existed = products.any((p) => p.id == newProduct.id);
    if (existed) {
      print('❌ Lỗi: ID ${newProduct.id} đã tồn tại!');
      return;
    }
    products.add(newProduct);
    print('✅ Đã thêm: ${newProduct.name}');
  }

  // ===== XÓA sản phẩm theo id =====
  static void deleteProduct(int id) {
    int index = products.indexWhere((p) => p.id == id);
    if (index != -1) {
      print('✅ Đã xóa: ${products[index].name}');
      products.removeAt(index);
    } else {
      print('❌ Không tìm thấy sản phẩm có ID = $id');
    }
  }

  // ===== SỬA sản phẩm theo id =====
  static void updateProduct(
      int id, {
        String? newName,
        String? newImage,
        double? newPrice,
      }) {
    for (var p in products) {
      if (p.id == id) {
        if (newName != null) p.name = newName;
        if (newImage != null) p.image = newImage;
        if (newPrice != null) p.price = newPrice;
        print('✅ Đã cập nhật: $p');
        return;
      }
    }
    print('❌ Không tìm thấy sản phẩm có ID = $id');
  }

  // ===== TÌM KIẾM theo tên =====
  static void searchByName(String keyword) {
    print('🔍 Kết quả tìm kiếm "$keyword":');
    var results = products
        .where((p) => p.name.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
    if (results.isEmpty) {
      print('  Không tìm thấy sản phẩm nào!');
    } else {
      for (var p in results) {
        p.display();
      }
    }
  }

  // ===== TÌM KIẾM theo ID =====
  static void searchById(int id) {
    print('🔍 Tìm kiếm sản phẩm ID = $id:');
    try {
      var p = products.firstWhere((p) => p.id == id);
      p.display();
    } catch (_) {
      print('  Không tìm thấy!');
    }
  }

  // ===== TÌM KIẾM theo khoảng giá =====
  static void searchByPriceRange(double min, double max) {
    print('🔍 Sản phẩm giá từ ${min.toStringAsFixed(0)}đ đến ${max.toStringAsFixed(0)}đ:');
    var results = products
        .where((p) => p.price >= min && p.price <= max)
        .toList();
    if (results.isEmpty) {
      print('  Không có sản phẩm nào trong khoảng giá này!');
    } else {
      for (var p in results) {
        p.display();
      }
    }
  }

  // ===== SẮP XẾP theo giá =====
  static void sortByPrice({bool ascending = true}) {
    products.sort((a, b) =>
    ascending ? a.price.compareTo(b.price) : b.price.compareTo(a.price));
    print(ascending
        ? ' Đã sắp xếp theo giá TĂNG DẦN'
        : ' Đã sắp xếp theo giá GIẢM DẦN');
  }

  // ===== SẮP XẾP theo tên A→Z =====
  static void sortByName() {
    products.sort((a, b) => a.name.compareTo(b.name));
    print(' Đã sắp xếp theo tên A→Z');
  }

  // ===== THỐNG KÊ =====
  static void statistics() {
    if (products.isEmpty) {
      print('Không có dữ liệu!');
      return;
    }
    double total = products.fold(0, (sum, p) => sum + p.price);
    double avg = total / products.length;
    var maxP = products.reduce((a, b) => a.price > b.price ? a : b);
    var minP = products.reduce((a, b) => a.price < b.price ? a : b);

    print('─' * 50);
    print('               THỐNG KÊ');
    print('─' * 50);
    print('📦 Tổng sản phẩm : ${products.length}');
    print('💰 Giá trung bình: ${avg.toStringAsFixed(0)}đ');
    print('📈 Đắt nhất      : ${maxP.name} (${maxP.price.toStringAsFixed(0)}đ)');
    print('📉 Rẻ nhất       : ${minP.name} (${minP.price.toStringAsFixed(0)}đ)');
    print('─' * 50);
  }
}