/// Represents a menu item available in the NusaKantin campus canteen.
class MenuItem {
  const MenuItem({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.harga,
    required this.deskripsi,
  });

  final String id;
  final String nama;
  final String kategori;
  final int harga;
  final String deskripsi;
}

/// Represents an ordered menu item along with its quantity.
class OrderItem {
  const OrderItem({
    required this.menuItem,
    required this.jumlah,
  });

  final MenuItem menuItem;
  final int jumlah;

  int get subtotal => menuItem.harga * jumlah;

  OrderItem copyWith({int? jumlah}) {
    return OrderItem(
      menuItem: menuItem,
      jumlah: jumlah ?? this.jumlah,
    );
  }
}
