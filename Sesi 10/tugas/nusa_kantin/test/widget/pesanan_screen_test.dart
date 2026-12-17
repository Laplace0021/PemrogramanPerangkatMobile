import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kantin/ui/menu/menu_view_model.dart';
import 'package:nusa_kantin/ui/pesanan/pesanan_screen.dart';

void main() {
  Widget app(MenuViewModel viewModel) =>
      MaterialApp(home: Scaffold(body: PesananScreen(viewModel: viewModel)));

  testWidgets('menampilkan ringkasan pesanan awal', (tester) async {
    final viewModel = MenuViewModel();
    addTearDown(viewModel.dispose);

    await tester.pumpWidget(app(viewModel));
    await tester.pumpAndSettle();

    // Default: m1 x1 (15.000) + m5 x2 (10.000) = 25.000, 3 item.
    expect(find.text('Total (3 item)'), findsOneWidget);
    expect(find.text('Rp 25.000'), findsOneWidget);
  });

  testWidgets('keadaan kosong menampilkan petunjuk', (tester) async {
    final viewModel = MenuViewModel()..clearOrders();
    addTearDown(viewModel.dispose);

    await tester.pumpWidget(app(viewModel));

    expect(find.text('Belum ada pesanan'), findsOneWidget);
  });

  testWidgets('tombol tambah menambah jumlah pesanan', (tester) async {
    final viewModel = MenuViewModel();
    addTearDown(viewModel.dispose);

    await tester.pumpWidget(app(viewModel));
    final first = viewModel.orderItems.first.menuItem;

    await tester.tap(find.byTooltip('Tambah ${first.nama}'));
    await tester.pumpAndSettle();

    expect(viewModel.quantityFor(first.id), 2);
  });

  testWidgets('tombol hapus mengeluarkan item dari pesanan', (tester) async {
    final viewModel = MenuViewModel();
    addTearDown(viewModel.dispose);

    await tester.pumpWidget(app(viewModel));
    final first = viewModel.orderItems.first.menuItem;

    await tester.tap(find.byTooltip('Hapus ${first.nama}'));
    await tester.pumpAndSettle();

    expect(viewModel.quantityFor(first.id), 0);
  });

  testWidgets('checkout mengosongkan pesanan dan menampilkan snackbar', (
    tester,
  ) async {
    final viewModel = MenuViewModel();
    addTearDown(viewModel.dispose);

    await tester.pumpWidget(app(viewModel));

    await tester.tap(find.text('Pesan Sekarang'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(viewModel.orderItems, isEmpty);
    expect(find.textContaining('berhasil dikirim'), findsOneWidget);
  });

  testWidgets('portrait dan landscape tidak overflow', (tester) async {
    final viewModel = MenuViewModel();
    addTearDown(viewModel.dispose);
    addTearDown(tester.view.reset);

    tester.view.physicalSize = const Size(1170, 2532); // 390 x 844 portrait
    tester.view.devicePixelRatio = 3;
    await tester.pumpWidget(app(viewModel));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    tester.view.physicalSize = const Size(2532, 1170); // 844 x 390 landscape
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
