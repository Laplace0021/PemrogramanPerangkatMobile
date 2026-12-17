import 'package:flutter/foundation.dart';

import '../../data/repositories/menu_repository.dart';
import '../../domain/models/menu_item.dart';

/// Manages menu filtering, active selection, and canteen order state.
class MenuViewModel extends ChangeNotifier {
  MenuViewModel({MenuRepository repository = const MenuRepository()})
      : _allItems = repository.getMenuItems() {
    if (_allItems.isNotEmpty) {
      _selectedItem = _allItems.first;
      // Pre-populate a sample order so the Pesanan screen is immediately informative.
      _orders[_allItems[0].id] = OrderItem(menuItem: _allItems[0], jumlah: 1);
      if (_allItems.length > 4) {
        _orders[_allItems[4].id] = OrderItem(menuItem: _allItems[4], jumlah: 2);
      }
    }
  }

  late final List<MenuItem> _allItems;
  String _selectedCategory = MenuRepository.categories.first;
  MenuItem? _selectedItem;
  final Map<String, OrderItem> _orders = {};

  List<String> get categories => MenuRepository.categories;
  String get selectedCategory => _selectedCategory;
  MenuItem? get selectedItem => _selectedItem;

  List<MenuItem> get filteredItems {
    if (_selectedCategory == 'Semua') {
      return _allItems;
    }
    return _allItems
        .where((item) => item.kategori == _selectedCategory)
        .toList(growable: false);
  }

  List<OrderItem> get orderItems => _orders.values.toList(growable: false);

  int get totalItemCount =>
      _orders.values.fold(0, (sum, item) => sum + item.jumlah);

  int get totalHarga =>
      _orders.values.fold(0, (sum, item) => sum + item.subtotal);

  int quantityFor(String menuId) => _orders[menuId]?.jumlah ?? 0;

  void selectCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    final items = filteredItems;
    if (items.isNotEmpty &&
        (_selectedItem == null ||
            !items.any((item) => item.id == _selectedItem!.id))) {
      _selectedItem = items.first;
    }
    notifyListeners();
  }

  void selectItem(MenuItem item) {
    if (_selectedItem?.id == item.id) return;
    _selectedItem = item;
    notifyListeners();
  }

  void addToOrder(MenuItem item) {
    final existing = _orders[item.id];
    if (existing != null) {
      _orders[item.id] = existing.copyWith(jumlah: existing.jumlah + 1);
    } else {
      _orders[item.id] = OrderItem(menuItem: item, jumlah: 1);
    }
    notifyListeners();
  }

  void decrementOrder(String menuId) {
    final existing = _orders[menuId];
    if (existing == null) return;
    if (existing.jumlah <= 1) {
      _orders.remove(menuId);
    } else {
      _orders[menuId] = existing.copyWith(jumlah: existing.jumlah - 1);
    }
    notifyListeners();
  }

  void removeOrder(String menuId) {
    if (_orders.remove(menuId) != null) {
      notifyListeners();
    }
  }

  void clearOrders() {
    if (_orders.isEmpty) return;
    _orders.clear();
    notifyListeners();
  }
}
