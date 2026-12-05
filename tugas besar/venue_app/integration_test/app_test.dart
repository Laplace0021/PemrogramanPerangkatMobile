import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:wonderpass/app.dart';
import 'package:wonderpass/config/dependencies.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Alur lengkap user: Login admin -> Denah -> Misi -> Merch -> Insight',
      (tester) async {
    await tester.pumpWidget(
      buildAppWithDependencies(child: const ParkFlowApp()),
    );
    await tester.pumpAndSettle();

    // 1. Login sebagai admin
    expect(find.text('WonderPass'), findsOneWidget);
    await tester.ensureVisible(find.text('admin'));
    await tester.tap(find.text('admin'));
    await tester.pump();

    await tester.ensureVisible(find.text('Masuk'));
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle(const Duration(seconds: 2));

    expect(find.text('Beranda'), findsOneWidget);

    // 2. Buka tab Denah & filter kategori Kuliner (Food)
    await tester.tap(find.text('Denah'));
    await tester.pumpAndSettle();
    expect(find.text('Explore Lands'), findsOneWidget);

    await tester.tap(find.text('Food'));
    await tester.pumpAndSettle();
    expect(find.text('Plaza Inn Dining'), findsWidgets);

    // 3. Buka tab Misi & centang 1 misi
    await tester.tap(find.text('Misi'));
    await tester.pumpAndSettle();
    expect(find.text('0 of 7 Done'), findsOneWidget);

    await tester.tap(find.byType(CheckboxListTile).first);
    await tester.pumpAndSettle();
    expect(find.text('1 of 7 Done'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Completed'), 200);
    expect(find.text('Completed'), findsOneWidget);

    // 4. Buka tab Merch & pastikan poin terupdate
    await tester.tap(find.text('Merch'));
    await tester.pumpAndSettle();
    expect(find.text('Merch Collection'), findsOneWidget);
    expect(find.text('30'), findsOneWidget);

    // 5. Buka tab Insight (fitur buatan sendiri)
    await tester.tap(find.text('Insight'));
    await tester.pumpAndSettle();
    expect(find.text('Operations Center'), findsOneWidget);
    expect(find.text('Land Traffic'), findsOneWidget);
  });
}
