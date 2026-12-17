# NusaKantin

Aplikasi menu kantin kampus dan pesanan berbasis Flutter (Web & Android) dengan desain responsif Material 3.

## Fitur Responsif

- **Breakpoints (`MediaQuery.sizeOf(context)`)**:
  - `compact` (`< 600`): `NavigationBar` di bawah, daftar menu menggunakan `ListView.builder`, detail menu tampil pada modal bottom sheet.
  - `medium` (`600–839`, atau tinggi `< 480` seperti HP landscape): `NavigationRail`, grid menu menggunakan `SliverGridDelegateWithMaxCrossAxisExtent`, dan panel detail menu di samping.
  - `expanded` (`>= 840` dengan tinggi `>= 480`): `NavigationRail` (menjadi `extended: true` pada lebar `>= 1080`), grid menu, dan panel detail menu berdampingan.
- **`LayoutBuilder`**: Digunakan pada `MenuDetail` agar tata letak header dan konten menyesuaikan lebar panel induknya.
- **`Wrap` & `SafeArea`**: Chip filter kategori menggunakan `Wrap` dan setiap halaman dibungkus `SafeArea`.
- **Aksesibilitas & Orientasi**: Aman dari overflow pada pembesaran teks 200% (`TextScaler.linear(2.0)`) dan saat perangkat diputar ke mode landscape.

## Struktur Folder

```text
lib/
├── main.dart
├── domain/
│   └── models/
│       └── menu_item.dart
├── data/
│   └── repositories/
│       └── menu_repository.dart
└── ui/
    ├── core/
    │   └── window_size.dart
    ├── menu/
    │   ├── menu_view_model.dart
    │   ├── menu_screen.dart
    │   └── widgets/
    │       ├── menu_list.dart
    │       ├── menu_grid.dart
    │       └── menu_detail.dart
    └── pesanan/
        └── pesanan_screen.dart
test/
├── unit/
│   ├── menu_item_test.dart          # MenuItem & OrderItem
│   ├── menu_repository_test.dart    # data menu contoh
│   ├── menu_view_model_test.dart    # formatRupiah, filter, keranjang
│   └── window_size_test.dart        # batas compact/medium/expanded
└── widget/
    ├── responsive_layout_test.dart  # HP/tablet via physicalSize
    ├── menu_detail_test.dart        # LayoutBuilder sempit vs lebar
    ├── menu_list_test.dart          # ListView + aksi
    ├── menu_grid_test.dart          # GridView + huruf 200%
    └── pesanan_screen_test.dart     # ringkasan, checkout, orientasi
integration_test/
└── app_test.dart                    # alur end-to-end
test_driver/
└── integration_test.dart            # driver untuk flutter drive
docs/
└── screenshots/                     # tempat menyimpan screenshot README
```

## Menjalankan Aplikasi & Pengujian

```bash
# Jalankan di Chrome (Web)
flutter run -d chrome

# Jalankan di Android
flutter run

# Analisis kode
flutter analyze

# Unit test & Widget test
flutter test

# Integration test
flutter test integration_test/app_test.dart
```

## Screenshot

### HP — Portrait (`< 600`)

| Menu | Pesanan |
|---|---|
| ![Menu HP portrait](docs/screenshots/menu_phone.png) | ![Pesanan HP portrait](docs/screenshots/pesanan_phone.png) |

### HP — Landscape

| Menu | Pesanan |
|---|---|
| ![Menu HP landscape](docs/screenshots/menu_phone_landscape.png) | ![Pesanan HP landscape](docs/screenshots/pesanan_phone_landscape.png) |

### Tablet / Jendela Lebar (`>= 840`)

| Menu (grid + detail) | Pesanan |
|---|---|
| ![Menu tablet](docs/screenshots/menu_tablet.png) | ![Pesanan tablet](docs/screenshots/pesanan_tablet.png) |
