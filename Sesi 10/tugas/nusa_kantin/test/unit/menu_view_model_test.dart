import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kantin/data/repositories/menu_repository.dart';
import 'package:nusa_kantin/domain/models/menu_item.dart';
import 'package:nusa_kantin/ui/core/window_size.dart';
import 'package:nusa_kantin/ui/menu/menu_view_model.dart';

void main() {
  group('formatRupiah', () {
    test('formats thousands with dot separators', () {
      expect(formatRupiah(5000), 'Rp 5.000');
      expect(formatRupiah(15000), 'Rp 15.000');
      expect(formatRupiah(1250000), 'Rp 1.250.000');
      expect(formatRupiah(0), 'Rp 0');
    });
  });

  group('OrderItem', () {
    test('computes subtotal and copyWith correctly', () {
      const item = MenuItem(
        id: 't1',
        nama: 'Nasi Goreng',
        kategori: 'Makanan Berat',
        harga: 15000,
        deskripsi: 'Enak',
      );
      const order = OrderItem(menuItem: item, jumlah: 2);
      expect(order.subtotal, 30000);

      final updated = order.copyWith(jumlah: 3);
      expect(updated.jumlah, 3);
      expect(updated.subtotal, 45000);
    });
  });

  group('MenuViewModel', () {
    test('filters items by category and updates selectedItem when needed', () {
      final vm = MenuViewModel();
      expect(vm.selectedCategory, 'Semua');
      expect(vm.filteredItems.length, const MenuRepository().getMenuItems().length);

      vm.selectCategory('Minuman');
      expect(vm.filteredItems.every((e) => e.kategori == 'Minuman'), isTrue);
      expect(vm.selectedItem?.kategori, 'Minuman');
    });

    test('adds, decrements, removes, and clears orders accurately', () {
      final vm = MenuViewModel();
      vm.clearOrders();
      expect(vm.orderItems, isEmpty);
      expect(vm.totalItemCount, 0);
      expect(vm.totalHarga, 0);

      final item = vm.filteredItems.first;
      vm.addToOrder(item);
      vm.addToOrder(item);
      expect(vm.quantityFor(item.id), 2);
      expect(vm.totalItemCount, 2);
      expect(vm.totalHarga, item.harga * 2);

      vm.decrementOrder(item.id);
      expect(vm.quantityFor(item.id), 1);

      vm.decrementOrder(item.id);
      expect(vm.quantityFor(item.id), 0);
      expect(vm.orderItems, isEmpty);

      vm.addToOrder(item);
      vm.removeOrder(item.id);
      expect(vm.orderItems, isEmpty);
    });
  });
}
