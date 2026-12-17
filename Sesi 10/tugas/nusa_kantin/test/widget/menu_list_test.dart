import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kantin/data/repositories/menu_repository.dart';
import 'package:nusa_kantin/domain/models/menu_item.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_list.dart';

void main() {
  final items = const MenuRepository().getMenuItems().take(3).toList();

  testWidgets('menampilkan item dan meneruskan aksi', (tester) async {
    MenuItem? selected;
    MenuItem? added;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MenuList(
            items: items,
            selectedItemId: items.first.id,
            onSelectItem: (item) => selected = item,
            onAddToOrder: (item) => added = item,
          ),
        ),
      ),
    );

    expect(find.text(items.first.nama), findsOneWidget);

    await tester.tap(find.text(items.first.nama));
    expect(selected, same(items.first));

    await tester.tap(find.byTooltip('Tambah ${items.first.nama}'));
    expect(added, same(items.first));
  });

  testWidgets('kosong menampilkan pesan', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MenuList(
            items: const [],
            selectedItemId: null,
            onSelectItem: _ignore,
            onAddToOrder: _ignore,
          ),
        ),
      ),
    );

    expect(find.text('Belum ada menu pada kategori ini.'), findsOneWidget);
  });
}

void _ignore(MenuItem _) {}
