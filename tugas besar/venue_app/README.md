# `wonderpass` — Disneyland Park Explorer

**Tema:** Eksplorasi & Analisis Pergerakan Pengunjung **Disneyland Park**
(Main Street U.S.A., Fantasyland, Tomorrowland, Adventureland, Mickey's Toontown, dan Star Wars: Galaxy's Edge).

Tema ini dipilih karena taman bermain berukuran besar sering mengalami penumpukan antrean pada wahana populer sementara area lain masih lengang. Dengan menggabungkan denah interaktif, misi foto berpoin, dan galeri merchandise, pengunjung terdorong menjelajahi area yang lebih sepi secara menyenangkan sekaligus membantu pemerataan keramaian taman.

## Tentang Aplikasi

**`wonderpass` (WonderPass — Disneyland Park Explorer)** adalah aplikasi mobile berbasis Flutter dengan arsitektur berlapis (**View → ViewModel → Repository → Service**) untuk memandu pengunjung menjelajahi taman bermain sekaligus memantau distribusi keramaian antar-area:

1. **Eksplorasi Denah & Zona (`Denah`):** Pengunjung dapat melihat peta interaktif taman bermain lengkap dengan indikator kepadatan warna (*Rendah*, *Sedang*, *Padat*) dan memfilter daftar land berdasarkan kategori **Wahana**, **Parade**, dan **Kuliner** menggunakan `SegmentedButton`.
2. **Misi Interaktif & Bukti Foto (`Misi`):** Setiap land memiliki misi berhadiah *Magic Points* yang dapat langsung dicentang (`CheckboxListTile`) atau diselesaikan dengan mengunggah bukti foto. Item yang selesai otomatis berpindah ke bagian *Completed*, mengurangi badge di tab Misi, dan memperbarui poin secara real-time di seluruh aplikasi melalui `ParkMissionRepository` (`ChangeNotifier`).
3. **Galeri & Penukaran Merchandise (`Merch`):** Poin yang terkumpul dapat digunakan untuk membuka koleksi merchandise eksklusif, dimulai dari **First Visit Castle Pin (0 Poin / Welcome Merch)** hingga tier lanjutan (*Mickey Ears Headband*, *Magic Kingdom Lanyard & Badge*, dan *Disneyland Spirit Jersey Tote*).
4. **Pusat Operasi & Analitik (`Insight` — Khusus Admin):** Cast Admin mendapatkan tab khusus untuk memantau KPI kepadatan, rekomendasi pengalihan arus pengunjung (*Dispersion Suggestion*), progres misi tiap land, serta ringkasan insight pergerakan pengunjung.

## Peran & Akses

| Fitur | Pengunjung | Cast Admin |
| :--- | :---: | :---: |
| Login | ✅ | ✅ |
| Beranda (sapaan nama, denah Disneyland, ringkasan merch, 3 misi teratas) | ✅ | ✅ |
| Denah & Land (`Wahana`, `Parade`, `Kuliner`) | ✅ | ✅ |
| Misi Checklist & Bukti Foto | ✅ | ✅ |
| Merch (galeri koleksi & penukaran poin) | ✅ | ✅ |
| Insight Operasional (KPI kepadatan, saran pemerataan arus, & performa per land) | ❌ | ✅ |

**Akun demo:** `rina` / `user123` (pengunjung) · `admin` / `admin123` (cast admin).

## Pemetaan Model Data

| Jenis Data | Model (`lib/domain/models/`) | Peran |
| :--- | :--- | :--- |
| **Data Utama** | `ParkZone` (`park_zone.dart`) | Zona/land Disneyland: kategori `Wahana`/`Parade`/`Kuliner`, keramaian (`Rendah`/`Sedang`/`Padat`), poin, posisi pada denah |
| **Data Aksi** | `ParkMission` (`park_mission.dart`) | Misi per land yang dapat dicentang (`CheckboxListTile`) maupun diselesaikan dengan bukti foto (`photoPath`), dilengkapi `copyWith()` |
| **Data Informasi** | `ParkInsight` (`park_insight.dart`) | Analitik pergerakan pengunjung (tab Insight admin) dan katalog merch Disneyland mulai dari *Welcome Merch* (0 poin) hingga tier berpoin |
| **Pengguna** | `AppUser` (`app_user.dart`) | Nama & peran pengguna (`user` / `admin`) |

## Fitur Buatan Sendiri: *Insight Operasional & Galeri Merch*

Halaman fitur buatan sendiri (`InsightMerchScreen` + `InsightMerchViewModel`) menampilkan ringkasan KPI keramaian taman bermain (jumlah zona padat, zona lengang, dan persentase penyelesaian misi), saran pemerataan arus pengunjung otomatis, performa misi per land, serta daftar insight analitik dan tier merchandise dari `ParkInsightRepository`. Untuk pengunjung, katalog merchandise juga tersedia secara interaktif di tab **Merch** (`MerchGalleryScreen`).

## Struktur Folder Proyek

```text
lib/
├── main.dart
├── app.dart
├── config/
│   └── dependencies.dart
├── domain/
│   └── models/
│       ├── park_zone.dart
│       ├── park_mission.dart
│       ├── park_insight.dart
│       └── app_user.dart
├── data/
│   ├── services/
│   │   └── park_flow_service.dart
│   └── repositories/
│       ├── park_zone_repository.dart
│       ├── park_mission_repository.dart
│       ├── park_insight_repository.dart
│       └── auth_repository.dart
└── ui/
    ├── auth/
    │   ├── login_view_model.dart
    │   └── login_screen.dart
    ├── core/
    │   ├── shell/
    │   │   └── app_shell.dart
    │   └── widgets/
    │       ├── floor_map.dart
    │       ├── merch_gallery.dart
    │       ├── mission_photo_sheet.dart
    │       └── shared_widgets.dart
    ├── home/
    │   ├── home_view_model.dart
    │   └── home_screen.dart
    ├── zona_list/
    │   ├── zona_list_view_model.dart
    │   └── zona_list_screen.dart
    ├── mission_checklist/
    │   ├── mission_checklist_view_model.dart
    │   └── mission_checklist_screen.dart
    ├── merch_gallery/
    │   ├── merch_gallery_view_model.dart
    │   └── merch_gallery_screen.dart
    └── insight_merch/
        ├── insight_merch_view_model.dart
        └── insight_merch_screen.dart

test/
├── widget_test.dart
├── data/
│   └── mission_and_auth_test.dart
└── ui/
    ├── home/
    │   └── home_view_model_test.dart
    ├── zona_list/
    │   └── zona_list_view_model_test.dart
    ├── merch_gallery/
    │   └── merch_gallery_view_model_test.dart
    └── insight_merch/
        └── insight_merch_view_model_test.dart

integration_test/
└── app_test.dart
```

## Tangkapan Layar (*Screenshots*)

### 1. Halaman Login & Fitur Interaktif

| Login | Pengerjaan Misi (Bukti Foto) | Penukaran Merch |
| :---: | :---: | :---: |
| ![Login](screenshots/login.png) | ![Pengerjaan Misi](screenshots/pengerjaan_misi.png) | ![Penukaran Merch](screenshots/penukaran_merch.png) |

### 2. Setiap Tab Navigasi

| Tab Beranda (Atas) | Tab Beranda (Denah) | Tab Denah & Land | Tab Checklist Misi | Tab Merch | Tab Insight (Admin) |
| :---: | :---: | :---: | :---: | :---: | :---: |
| ![Beranda 1](screenshots/beranda_1.png) | ![Beranda 2](screenshots/beranda_2.png) | ![Denah](screenshots/denah.png) | ![Misi](screenshots/misi.png) | ![Merch](screenshots/merch.png) | ![Insight](screenshots/insight.png) |

### 3. Perbandingan Sebelum dan Sesudah Item Dicentang

| Sebelum Misi Dicentang | Sesudah Misi Dicentang |
| :---: | :---: |
| ![Sebelum](screenshots/misi.png) | ![Sesudah](screenshots/misi_sesudah.png) |

## Menjalankan Aplikasi & Pengujian

```bash
flutter create .        # sekali, jika folder android/ios belum ada
flutter pub get
flutter run
flutter test
```

### Hasil `flutter test`

```text
$ flutter test
00:06 +16: All tests passed!
```

### Menjalankan Integration Test

```bash
flutter test integration_test/app_test.dart -d windows
```
