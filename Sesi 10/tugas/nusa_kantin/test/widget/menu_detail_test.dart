import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kantin/data/repositories/menu_repository.dart';
import 'package:nusa_kantin/domain/models/menu_item.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_detail.dart';

void main() {
  final item = const MenuRepository().getMenuItems().first;

  Widget detailIn(double width, {int quantity = 0, ValueChanged<MenuItem>? onAdd}) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: width,
            height: 600,
            child: MenuDetail(
              item: item,
              quantityInOrder: quantity,
              onAddToOrder: onAdd ?? (_) {},
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('tanpa pilihan menampilkan petunjuk', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: MenuDetail(
            item: null,
            quantityInOrder: 0,
            onAddToOrder: _ignore,
          ),
        ),
      ),
    );

    expect(find.text('Pilih menu untuk melihat detail.'), findsOneWidget);
  });

  testWidgets('ruang induk sempit: ikon di atas judul', (tester) async {
    await tester.pumpWidget(detailIn(300)); // < 320 -> header kolom

    final icon = tester.getBottomLeft(find.byIcon(Icons.restaurant_menu));
    final title = tester.getTopLeft(find.text(item.nama));
    expect(title.dy, greaterThan(icon.dy));
  });

  testWidgets('ruang induk lebar: ikon di samping judul', (tester) async {
    await tester.pumpWidget(detailIn(500)); // >= 320 -> header baris

    final icon = tester.getTopRight(find.byIcon(Icons.restaurant_menu));
    final title = tester.getTopLeft(find.text(item.nama));
    expect(title.dx, greaterThan(icon.dx));
  });

  testWidgets('menampilkan jumlah yang sudah dipesan', (tester) async {
    await tester.pumpWidget(detailIn(500, quantity: 2));

    expect(find.text('Sudah di pesanan: 2 porsi'), findsOneWidget);
  });

  testWidgets('tombol tambah meneruskan menu yang dipilih', (tester) async {
    MenuItem? added;
    await tester.pumpWidget(detailIn(500, onAdd: (menu) => added = menu));

    await tester.ensureVisible(find.text('Tambah ke Pesanan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tambah ke Pesanan'));

    expect(added, same(item));
  });
}

void _ignore(MenuItem _) {}
