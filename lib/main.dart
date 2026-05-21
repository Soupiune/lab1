import 'product.dart';
import 'product_dao.dart';

void main() {
  final dao = ProductDAO();

  print('\n>>> 1. HIỂN THỊ BAN ĐẦU');
  dao.displayAll();

  print('\n>>> 2. THÊM SẢN PHẨM');
  dao.add(Product(id: 6, name: 'Dép lào',   image: 'dep.jpg',      price: 80000));
  dao.add(Product(id: 7, name: 'Áo khoác',  image: 'ao_khoac.jpg', price: 420000));
  dao.add(Product(id: 1, name: 'Test trùng',image: 'test.jpg',      price: 999));  // trùng ID

  print('\n>>> 3. FACTORY — tạo từ JSON');
  var p = Product.fromJson({'id': 8, 'name': 'Balo', 'image': 'balo.jpg', 'price': 330000});
  print('Từ JSON: $p');
  dao.add(p);

  print('\n>>> 4. CONST CONSTRUCTOR');
  const fixedProduct = Product.constant(id: 99, name: 'Hàng mẫu', image: 'mau.jpg', price: 0);
  print('Const product: $fixedProduct');

  print('\n>>> 5. SỬA SẢN PHẨM (ID = 1, dùng copyWith)');
  var old = dao.findById(1);
  if (old != null) {
    dao.edit(old.copyWith(name: 'Áo thun cao cấp', price: 200000));
  }

  print('\n>>> 6. TÌM KIẾM THEO TÊN "áo"');
  var results = dao.searchByName('áo');
  results.forEach(print);

  print('\n>>> 7. TÌM THEO ID = 3');
  print(dao.findById(3) ?? 'Không tìm thấy');

  print('\n>>> 8. TÌM THEO KHOẢNG GIÁ 100k–300k');
  dao.searchByPriceRange(100000, 300000).forEach(print);

  print('\n>>> 9. TĂNG GIÁ 10%');
  dao.increasePrice();
  dao.displayAll();

  print('\n>>> 10. SẮP XẾP THEO GIÁ TĂNG DẦN');
  dao.sortByPrice(ascending: true);
  dao.displayAll();

  print('\n>>> 11. XÓA ID = 4');
  dao.delete(4);

  print('\n>>> 12. THỐNG KÊ CUỐI');
  dao.statistics();
}