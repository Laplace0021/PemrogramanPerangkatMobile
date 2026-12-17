import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kantin/main.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_detail.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_grid.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_list.dart';

void main() {
  testWidgets(
    'Compact phone layout uses NavigationBar and MenuList without overflow',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const NusaKantinApp());
      await tester.pumpAndSettle();

      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.byType(NavigationRail), findsNothing);
      expect(find.byType(MenuList), findsOneWidget);
      expect(find.byType(MenuGrid), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Expanded tablet layout uses NavigationRail, MenuGrid, and MenuDetail side-by-side',
    (tester) async {
      tester.view.physicalSize = const Size(1024, 768);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const NusaKantinApp());
      await tester.pumpAndSettle();

      expect(find.byType(NavigationRail), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);
      expect(find.byType(MenuGrid), findsOneWidget);
      expect(find.byType(MenuDetail), findsOneWidget);
      expect(find.byType(MenuList), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    '200% text scale and landscape orientation render Menu and Pesanan without overflow',
    (tester) async {
      tester.view.physicalSize = const Size(740, 380);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(
            size: Size(740, 380),
            textScaler: TextScaler.linear(2.0),
          ),
          child: const NusaKantinApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);

      // Navigate to Pesanan screen and verify no overflow in landscape + 200% text scale.
      await tester.tap(find.text('Pesanan'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Total ('), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
