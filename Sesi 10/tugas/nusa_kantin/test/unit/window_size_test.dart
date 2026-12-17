import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kantin/ui/core/window_size.dart';

/// Membaca [WindowSizeClass] pada lebar tertentu lewat MediaQuery tiruan.
Future<WindowSizeClass> _classFor(WidgetTester tester, double width) async {
  late WindowSizeClass result;
  await tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(size: Size(width, 800)),
      child: Builder(
        builder: (context) {
          result = getWindowSizeClass(context);
          return const SizedBox.shrink();
        },
      ),
    ),
  );
  return result;
}

void main() {
  group('getWindowSizeClass (batas Material 3)', () {
    testWidgets('599 dp masih compact, 600 dp sudah medium', (tester) async {
      expect(await _classFor(tester, 599), WindowSizeClass.compact);
      expect(await _classFor(tester, 600), WindowSizeClass.medium);
    });

    testWidgets('839 dp masih medium, 840 dp sudah expanded', (tester) async {
      expect(await _classFor(tester, 839), WindowSizeClass.medium);
      expect(await _classFor(tester, 840), WindowSizeClass.expanded);
    });

    testWidgets('HP portrait 390 x 844 adalah compact', (tester) async {
      expect(await _classFor(tester, 390), WindowSizeClass.compact);
    });

    testWidgets('tablet portrait 768 dp adalah medium', (tester) async {
      expect(await _classFor(tester, 768), WindowSizeClass.medium);
    });

    testWidgets('tablet landscape 1024 dp adalah expanded', (tester) async {
      expect(await _classFor(tester, 1024), WindowSizeClass.expanded);
    });
  });
}
