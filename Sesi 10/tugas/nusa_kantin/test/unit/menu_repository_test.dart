import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kantin/data/repositories/menu_repository.dart';

void main() {
  const repository = MenuRepository();

  test('menyediakan 10 menu contoh', () {
    expect(repository.getMenuItems(), hasLength(10));
  });

  test('kategori pertama adalah "Semua"', () {
    expect(MenuRepository.categories.first, 'Semua');
  });

  test('id menu unik dan semua atribut terisi', () {
    final items = repository.getMenuItems();

    expect(items.map((item) => item.id).toSet(), hasLength(items.length));
    for (final item in items) {
      expect(item.nama, isNotEmpty);
      expect(item.deskripsi, isNotEmpty);
      expect(item.harga, greaterThan(0));
    }
  });

  test('setiap kategori menu ada di daftar kategori', () {
    final categories = MenuRepository.categories.toSet();
    for (final item in repository.getMenuItems()) {
      expect(categories.contains(item.kategori), isTrue);
    }
  });

  test('kategori mencakup seluruh jenis menu contoh', () {
    final kategoriMenu = repository.getMenuItems().map((e) => e.kategori).toSet();
    for (final kategori in kategoriMenu) {
      expect(MenuRepository.categories.contains(kategori), isTrue);
    }
  });
}
