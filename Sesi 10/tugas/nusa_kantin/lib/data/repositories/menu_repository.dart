import '../../domain/models/menu_item.dart';

/// Provides sample campus canteen menu items and categories.
class MenuRepository {
  const MenuRepository();

  static const List<String> categories = [
    'Semua',
    'Makanan Berat',
    'Minuman',
    'Camilan',
    'Paket Hemat',
  ];

  List<MenuItem> getMenuItems() {
    return const [
      MenuItem(
        id: 'm1',
        nama: 'Nasi Goreng Kampus',
        kategori: 'Makanan Berat',
        harga: 15000,
        deskripsi:
            'Nasi goreng spesial dengan telur mata sapi, suwiran ayam, acar segar, dan kerupuk renyah.',
      ),
      MenuItem(
        id: 'm2',
        nama: 'Ayam Geprek Sambal Matah',
        kategori: 'Makanan Berat',
        harga: 17000,
        deskripsi:
            'Ayam krispi digeprek dengan sambal matah khas Bali, lengkap dengan nasi hangat dan lalapan.',
      ),
      MenuItem(
        id: 'm3',
        nama: 'Soto Ayam Lamongan',
        kategori: 'Makanan Berat',
        harga: 14000,
        deskripsi:
            'Kuah kaldu kuning gurih dengan suwiran ayam, soun, telur rebus, dan taburan koya.',
      ),
      MenuItem(
        id: 'm4',
        nama: 'Mie Ayam Bakso',
        kategori: 'Makanan Berat',
        harga: 13000,
        deskripsi:
            'Mie kenyal dengan topping ayam kecap manis, dua buah bakso sapi, sawi hijau, dan pangsit.',
      ),
      MenuItem(
        id: 'm5',
        nama: 'Es Teh Manis Jumbo',
        kategori: 'Minuman',
        harga: 5000,
        deskripsi:
            'Teh melati pilihan disajikan dingin dengan es batu kristal dan gula pasir asli.',
      ),
      MenuItem(
        id: 'm6',
        nama: 'Es Jeruk Peras Segar',
        kategori: 'Minuman',
        harga: 7000,
        deskripsi:
            'Perasan jeruk manis segar tanpa pemanis buatan, cocok menemani makan siang di kampus.',
      ),
      MenuItem(
        id: 'm7',
        nama: 'Kopi Susu Gula Aren',
        kategori: 'Minuman',
        harga: 12000,
        deskripsi:
            'Espresso arabika dipadukan dengan susu segar creamy dan sirup gula aren alami.',
      ),
      MenuItem(
        id: 'm8',
        nama: 'Pisang Goreng Keju',
        kategori: 'Camilan',
        harga: 9000,
        deskripsi:
            'Pisang kepok goreng renyah dengan taburan keju parut dan susu kental manis.',
      ),
      MenuItem(
        id: 'm9',
        nama: 'Tahu Crispy Pedas',
        kategori: 'Camilan',
        harga: 8000,
        deskripsi:
            'Potongan tahu putih goreng tepung renyah dengan bumbu tabur balado pedas gurih.',
      ),
      MenuItem(
        id: 'm10',
        nama: 'Paket Kenyang Mahasiswa',
        kategori: 'Paket Hemat',
        harga: 20000,
        deskripsi:
            'Paket hemat berisi Ayam Geprek, Nasi Putih, Tahu Tempe, dan Es Teh Manis Jumbo.',
      ),
    ];
  }
}
