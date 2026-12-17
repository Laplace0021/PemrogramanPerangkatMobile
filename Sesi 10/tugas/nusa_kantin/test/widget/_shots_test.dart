import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kantin/main.dart';

const _fonts = r'C:\Users\Laplace\flutter\bin\cache\artifacts\material_fonts';

Future<void> _loadFont(String family, List<String> files) async {
  final loader = FontLoader(family);
  for (final f in files) {
    loader.addFont(
      Future.value(ByteData.sublistView(File('$_fonts\\$f').readAsBytesSync())),
    );
  }
  await loader.load();
}

void main() {
  setUpAll(() async {
    await _loadFont('Roboto', [
      'roboto-regular.ttf',
      'roboto-medium.ttf',
      'roboto-bold.ttf',
    ]);
    await _loadFont('MaterialIcons', ['materialicons-regular.otf']);
  });

  final shot = GlobalKey();

  Widget app() => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Roboto',
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFD84315)),
        ),
        home: RepaintBoundary(key: shot, child: const MainShell()),
      );

  Future<void> capture(WidgetTester tester, String name) async {
    await tester.pumpAndSettle();
    final boundary =
        shot.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 1.0);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('docs\\screenshots\\$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  }

  Future<void> run(
    WidgetTester tester,
    Size size,
    String name, {
    bool pesanan = false,
    String? tapItem,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(app());
    if (tapItem != null) {
      await tester.tap(find.text(tapItem).first);
    }
    if (pesanan) {
      await tester.tap(find.text('Pesanan'));
    }
    await capture(tester, name);
  }

  testWidgets('menu phone', (t) async {
    await run(t, const Size(390, 844), 'menu_phone');
  });

  testWidgets('pesanan phone', (t) async {
    await run(t, const Size(390, 844), 'pesanan_phone', pesanan: true);
  });

  testWidgets('menu phone landscape', (t) async {
    await run(t, const Size(844, 390), 'menu_phone_landscape',
        tapItem: 'Es Teh Manis Jumbo');
  });

  testWidgets('pesanan phone landscape', (t) async {
    await run(t, const Size(844, 390), 'pesanan_phone_landscape',
        pesanan: true);
  });

  testWidgets('menu tablet', (t) async {
    await run(t, const Size(1024, 768), 'menu_tablet',
        tapItem: 'Es Teh Manis Jumbo');
  });

  testWidgets('pesanan tablet', (t) async {
    await run(t, const Size(1024, 768), 'pesanan_tablet', pesanan: true);
  });
}
