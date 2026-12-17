import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kantin/data/repositories/menu_repository.dart';
import 'package:nusa_kantin/domain/models/menu_item.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_grid.dart';

void main() {
  final items = const MenuRepository().getMenuItems().take(6).toList();

  testWidgets('menampilkan item grid dan meneruskan aksi', (tester) async {
    MenuItem? selected;
    MenuItem? added;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MenuGrid(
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
          body: MenuGrid(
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

  testWidgets('huruf 200% tidak menyebabkan overflow', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MenuGrid(
            items: items,
            selectedItemId: null,
            onSelectItem: _ignore,
            onAddToOrder: _ignore,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(MenuGrid), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

void _ignore(MenuItem _) {}
