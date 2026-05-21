import 'product.dart';

class ProductDAO {
  List<Product> products = [
    Product(id: 1, name: 'Áo thun',      image: 'ao_thun.jpg',   price: 150000),
    Product(id: 2, name: 'Quần jeans',   image: 'quan_jeans.jpg', price: 350000),
    Product(id: 3, name: 'Giày sneaker', image: 'giay.jpg',       price: 500000),
    Product(id: 4, name: 'Mũ lưỡi trai',image: 'mu.jpg',         price: 120000),
    Product(id: 5, name: 'Túi xách',     image: 'tui.jpg',        price: 280000),
  ];

  // ───────────────────────────────────────────
  // HIỂN THỊ
  // ───────────────────────────────────────────
  void displayAll() {
    print('─' * 50);
    print('           DANH SÁCH SẢN PHẨM');
    print('─' * 50);
    if (products.isEmpty) {
      print('  (Danh sách trống)');
    } else {
      for (var p in products) {
        print(p);
      }
    }
    print('─' * 50);
  }

  // ───────────────────────────────────────────
  // THÊM
  // ───────────────────────────────────────────
  void add(Product product) {
    bool existed = products.any((p) => p.id == product.id);
    if (existed) {
      print(' ID ${product.id} đã tồn tại!');
      return;
    }
    products.add(product);
    print(' Đã thêm: ${product.name}');
  }

  // ───────────────────────────────────────────
  // SỬA (dùng copyWith vì Product có final)
  // ───────────────────────────────────────────
  void edit(Product updated) {
    int index = products.indexWhere((p) => p.id == updated.id);
    if (index == -1) {
      print(' Không tìm thấy ID = ${updated.id}');
      return;
    }
    products[index] = updated;
    print(' Đã cập nhật: ${products[index]}');
  }

  // ───────────────────────────────────────────
  // XÓA
  // ───────────────────────────────────────────
  void delete(int id) {
    int index = products.indexWhere((p) => p.id == id);
    if (index == -1) {
      print(' Không tìm thấy ID = $id');
      return;
    }
    print(' Đã xóa: ${products[index].name}');
    products.removeAt(index);
  }

  // ───────────────────────────────────────────
  // TÌM KIẾM
  // ───────────────────────────────────────────

  // Tìm theo ID — trả về Product? (null nếu không có)
  Product? findById(int id) {
    try {
      return products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  // Tìm theo tên (có thể ra nhiều kết quả)
  List<Product> searchByName(String keyword) {
    return products
        .where((p) => p.name.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
  }

  // Tìm theo khoảng giá
  List<Product> searchByPriceRange(double min, double max) {
    return products
        .where((p) => p.price >= min && p.price <= max)
        .toList();
  }

  // ───────────────────────────────────────────
  // TĂNG GIÁ 10% — dùng declarative (map)
  // ───────────────────────────────────────────
  void increasePrice() {
    products = products
        .map((p) => p.copyWith(price: p.price * 1.1))
        .toList();
    print(' Đã tăng giá tất cả sản phẩm lên 10%');
  }

  // ───────────────────────────────────────────
  // SẮP XẾP
  // ───────────────────────────────────────────
  void sortByPrice({bool ascending = true}) {
    products.sort((a, b) =>
    ascending ? a.price.compareTo(b.price) : b.price.compareTo(a.price));
    print(ascending ? '↑ Sắp xếp giá TĂNG DẦN' : '↓ Sắp xếp giá GIẢM DẦN');
  }

  void sortByName() {
    products.sort((a, b) => a.name.compareTo(b.name));
    print('↑ Sắp xếp tên A→Z');
  }

  // ───────────────────────────────────────────
  // THỐNG KÊ
  // ───────────────────────────────────────────
  void statistics() {
    if (products.isEmpty) { print('Không có dữ liệu!'); return; }
    double total = products.fold(0, (sum, p) => sum + p.price);
    double avg   = total / products.length;
    var maxP = products.reduce((a, b) => a.price > b.price ? a : b);
    var minP = products.reduce((a, b) => a.price < b.price ? a : b);
    print('─' * 50);
    print(' Tổng SP       : ${products.length}');
    print(' Giá TB        : ${avg.toStringAsFixed(0)}đ');
    print(' Đắt nhất      : ${maxP.name} (${maxP.price.toStringAsFixed(0)}đ)');
    print(' Rẻ nhất       : ${minP.name} (${minP.price.toStringAsFixed(0)}đ)');
    print('─' * 50);
  }
}