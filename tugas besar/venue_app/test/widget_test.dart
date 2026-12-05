import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wonderpass/app.dart';
import 'package:wonderpass/config/dependencies.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('ParkFlowApp Widget Tests', () {
    testWidgets('menampilkan halaman login saat belum masuk', (tester) async {
      await tester.pumpWidget(
        buildAppWithDependencies(child: const ParkFlowApp()),
      );

      expect(find.text('WonderPass'), findsOneWidget);
      expect(find.text('Discover the magic of Disneyland'), findsOneWidget);
    });

    testWidgets('login sebagai rina menampilkan 4 tab tanpa tab Insight',
        (tester) async {
      await tester.pumpWidget(
        buildAppWithDependencies(child: const ParkFlowApp()),
      );

      await tester.ensureVisible(find.text('rina'));
      await tester.tap(find.text('rina'));
      await tester.pump();

      await tester.ensureVisible(find.text('Masuk'));
      await tester.tap(find.text('Masuk'));
      await tester.pumpAndSettle(const Duration(seconds: 2));

      expect(find.text('Beranda'), findsOneWidget);
      expect(find.text('Denah'), findsOneWidget);
      expect(find.text('Misi'), findsOneWidget);
      expect(find.text('Merch'), findsOneWidget);
      expect(find.text('Insight'), findsNothing);
    });

    testWidgets('login sebagai admin dan centang misi di Checklist',
        (tester) async {
      await tester.pumpWidget(
        buildAppWithDependencies(child: const ParkFlowApp()),
      );

      await tester.ensureVisible(find.text('admin'));
      await tester.tap(find.text('admin'));
      await tester.pump();

      await tester.ensureVisible(find.text('Masuk'));
      await tester.tap(find.text('Masuk'));
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Admin memiliki 5 tab termasuk Insight
      expect(find.text('Insight'), findsOneWidget);

      // Pindah ke tab Misi
      await tester.tap(find.text('Misi'));
      await tester.pumpAndSettle();

      expect(find.text('0 of 7 Done'), findsOneWidget);
      expect(find.byType(CheckboxListTile), findsWidgets);

      // Centang misi pertama
      await tester.tap(find.byType(CheckboxListTile).first);
      await tester.pumpAndSettle();

      expect(find.text('1 of 7 Done'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Completed'), 200);
      expect(find.text('Completed'), findsOneWidget);
    });
  });
}
