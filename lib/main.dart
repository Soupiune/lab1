import 'package:flutter/material.dart';

// ============================================================
// main.dart
// Lab 1: Demo toàn bộ chức năng của lớp Product
// ============================================================

import 'product.dart';

void main() {
  // ─────────────────────────────────────
  // 1. HIỂN THỊ danh sách ban đầu
  // ─────────────────────────────────────
  print('\n>>> 1. HIỂN THỊ DANH SÁCH BAN ĐẦU');
  Product.displayAll();

  // ─────────────────────────────────────
  // 2. THÊM sản phẩm
  // ─────────────────────────────────────
  print('\n>>> 2. THÊM SẢN PHẨM');
  Product.addProduct(
    Product(id: 6, name: 'Dép lào', image: 'dep.jpg', price: 80000),
  );
  Product.addProduct(
    Product(id: 7, name: 'Áo khoác', image: 'ao_khoac.jpg', price: 420000),
  );
  // Thêm trùng ID → báo lỗi
  Product.addProduct(
    Product(id: 1, name: 'Test trùng', image: 'test.jpg', price: 999),
  );

  // ─────────────────────────────────────
  // 3. HIỂN THỊ sau khi thêm
  // ─────────────────────────────────────
  print('\n>>> 3. DANH SÁCH SAU KHI THÊM');
  Product.displayAll();

  // ─────────────────────────────────────
  // 4. SỬA sản phẩm
  // ─────────────────────────────────────
  print('\n>>> 4. SỬA SẢN PHẨM (ID = 1)');
  Product.updateProduct(1, newName: 'Áo thun cao cấp', newPrice: 200000);

  // Sửa ID không tồn tại → báo lỗi
  print('\n>>> 4b. SỬA SẢN PHẨM (ID = 99) — không tồn tại');
  Product.updateProduct(99, newName: 'Test');

  // ─────────────────────────────────────
  // 5. TÌM KIẾM theo tên
  // ─────────────────────────────────────
  print('\n>>> 5. TÌM KIẾM THEO TÊN "áo"');
  Product.searchByName('áo');

  // ─────────────────────────────────────
  // 6. TÌM KIẾM theo ID
  // ─────────────────────────────────────
  print('\n>>> 6. TÌM KIẾM THEO ID = 3');
  Product.searchById(3);

  // ─────────────────────────────────────
  // 7. TÌM KIẾM theo khoảng giá
  // ─────────────────────────────────────
  print('\n>>> 7. TÌM KIẾM THEO KHOẢNG GIÁ (100.000đ - 300.000đ)');
  Product.searchByPriceRange(100000, 300000);

  // ─────────────────────────────────────
  // 8. SẮP XẾP theo giá tăng dần
  // ─────────────────────────────────────
  print('\n>>> 8. SẮP XẾP THEO GIÁ TĂNG DẦN');
  Product.sortByPrice(ascending: true);
  Product.displayAll();

  // ─────────────────────────────────────
  // 9. SẮP XẾP theo giá giảm dần
  // ─────────────────────────────────────
  print('\n>>> 9. SẮP XẾP THEO GIÁ GIẢM DẦN');
  Product.sortByPrice(ascending: false);
  Product.displayAll();

  // ─────────────────────────────────────
  // 10. SẮP XẾP theo tên A→Z
  // ─────────────────────────────────────
  print('\n>>> 10. SẮP XẾP THEO TÊN A→Z');
  Product.sortByName();
  Product.displayAll();

  // ─────────────────────────────────────
  // 11. XÓA sản phẩm
  // ─────────────────────────────────────
  print('\n>>> 11. XÓA SẢN PHẨM (ID = 4)');
  Product.deleteProduct(4);

  // Xóa ID không tồn tại → báo lỗi
  print('\n>>> 11b. XÓA SẢN PHẨM (ID = 99) — không tồn tại');
  Product.deleteProduct(99);

  // ─────────────────────────────────────
  // 12. DANH SÁCH CUỐI CÙNG
  // ─────────────────────────────────────
  print('\n>>> 12. DANH SÁCH CUỐI CÙNG');
  Product.displayAll();

  // ─────────────────────────────────────
  // 13. THỐNG KÊ
  // ─────────────────────────────────────
  print('\n>>> 13. THỐNG KÊ');
  Product.statistics();
}