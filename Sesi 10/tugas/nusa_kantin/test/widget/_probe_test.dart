import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kantin/main.dart';

Future<void> _pump(WidgetTester tester, Size logical, {double ratio = 1}) async {
  tester.view.physicalSize = logical * ratio;
  tester.view.devicePixelRatio = ratio;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const NusaKantinApp());
  await tester.pumpAndSettle();
}

void main() {
  final sizes = <String, Size>{
    '320x640 (HP kecil)': const Size(320, 640),
    '360x800 (HP)': const Size(360, 800),
    '390x844 (HP portrait)': const Size(390, 844),
    '844x390 (HP landscape)': const Size(844, 390),
    '600x960 (medium min)': const Size(600, 960),
    '768x1024 (tablet portrait)': const Size(768, 1024),
    '1024x768 (tablet landscape)': const Size(1024, 768),
    '1280x800 (desktop)': const Size(1280, 800),
    '1920x1080 (desktop besar)': const Size(1920, 1080),
  };

  for (final entry in sizes.entries) {
    testWidgets('menu ${entry.key}', (tester) async {
      await _pump(tester, entry.value);
      expect(tester.takeException(), isNull, reason: entry.key);
    });

    testWidgets('pesanan ${entry.key}', (tester) async {
      await _pump(tester, entry.value);
      final pesanan = find.text('Pesanan');
      if (pesanan.evaluate().isNotEmpty) {
        await tester.tap(pesanan.first);
        await tester.pumpAndSettle();
      }
      expect(tester.takeException(), isNull, reason: entry.key);
    });
  }

  for (final entry in {
    '390x844 200%': const Size(390, 844),
    '844x390 200%': const Size(844, 390),
    '600x960 200%': const Size(600, 960),
  }.entries) {
    testWidgets('teks 200% ${entry.key}', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await _pump(tester, entry.value);
      expect(tester.takeException(), isNull, reason: entry.key);
    });
  }
}
