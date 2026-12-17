import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:nusa_kantin/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'End-to-end flow: filter menu, add item, manage order, and checkout',
    (tester) async {
      await tester.pumpWidget(const NusaKantinApp());
      await tester.pumpAndSettle();

      // Filter by Minuman category chip.
      await tester.tap(find.widgetWithText(FilterChip, 'Minuman'));
      await tester.pumpAndSettle();

      expect(find.text('Kopi Susu Gula Aren'), findsWidgets);

      // Add Kopi Susu Gula Aren to the order using its add button.
      await tester.tap(find.byTooltip('Tambah Kopi Susu Gula Aren'));
      await tester.pumpAndSettle();

      // Navigate to Pesanan screen.
      await tester.tap(find.text('Pesanan'));
      await tester.pumpAndSettle();

      expect(find.text('Kopi Susu Gula Aren'), findsOneWidget);

      // Checkout order.
      await tester.tap(find.text('Pesan Sekarang'));
      await tester.pumpAndSettle();

      expect(find.text('Belum ada pesanan'), findsOneWidget);
    },
  );
}
