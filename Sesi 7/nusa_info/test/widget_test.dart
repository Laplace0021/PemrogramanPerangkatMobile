import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:nusa_info/main.dart';
import 'package:nusa_info/providers/post_provider.dart';

void main() {
  testWidgets('App smoke test with Provider', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => PostProvider(),
        child: const NusaInfoApp(),
      ),
    );
    expect(find.text('Nusa Info'), findsOneWidget);
    expect(find.text('Untuk Anda'), findsOneWidget);
  });
}
