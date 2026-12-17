import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kantin/domain/models/menu_item.dart';

void main() {
  const item = MenuItem(
    id: 'x1',
    nama: 'Es Teh Manis',
    kategori: 'Minuman',
    harga: 5000,
    deskripsi: 'Teh dingin manis.',
  );

  group('MenuItem', () {
    test('menyimpan seluruh atribut', () {
      expect(item.id, 'x1');
      expect(item.nama, 'Es Teh Manis');
      expect(item.kategori, 'Minuman');
      expect(item.harga, 5000);
      expect(item.deskripsi, 'Teh dingin manis.');
    });
  });

  group('OrderItem', () {
    test('subtotal = harga x jumlah', () {
      expect(const OrderItem(menuItem: item, jumlah: 3).subtotal, 15000);
    });

    test('jumlah nol menghasilkan subtotal nol', () {
      expect(const OrderItem(menuItem: item, jumlah: 0).subtotal, 0);
    });

    test('copyWith hanya mengganti jumlah', () {
      const order = OrderItem(menuItem: item, jumlah: 1);
      final updated = order.copyWith(jumlah: 4);

      expect(updated.jumlah, 4);
      expect(updated.subtotal, 20000);
      expect(updated.menuItem, same(item)); // menu tetap sama
      expect(order.copyWith().jumlah, 1); // tanpa argumen tidak berubah
    });
  });
}
