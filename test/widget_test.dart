
import 'package:flutter_test/flutter_test.dart';
import 'package:wishlistku/main.dart';

void main() {
  testWidgets('WishListKu berhasil ditampilkan',
      (WidgetTester tester) async {
    await tester.pumpWidget(const WishListKuApp());

    expect(find.text('WishListKu'), findsOneWidget);
    expect(find.text('Halo, Selamat Datang!'), findsOneWidget);
  });
}
