
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tr_5/main.dart';

void main() {
  testWidgets(
    'Tombol favorit mengubah ikon setelah ditekan',
    (tester) async {
      // Menjalankan aplikasi
      await tester.pumpWidget(
        const DapurMamakApp(),
      );

      // Memastikan tombol favorit tersedia
      final tombolFavorit = find.byTooltip(
        'Tambahkan ke favorit',
      ).first;

      expect(tombolFavorit, findsOneWidget);

      // Memastikan ikon awal berupa hati kosong
      expect(
        find.byIcon(Icons.favorite_border),
        findsNWidgets(4),
      );

      // Memastikan tombol terlihat di layar
      await tester.ensureVisible(tombolFavorit);
      await tester.pump();

      // Menekan tombol favorit
      await tester.tap(tombolFavorit);
      await tester.pump();

      // Memastikan ikon berubah menjadi hati terisi
      expect(
        find.byIcon(Icons.favorite),
        findsOneWidget,
      );

      // Memastikan SnackBar muncul
      expect(
        find.text('Nasi Gurih Medan ditambahkan ke favorit'),
        findsOneWidget,
      );
    },
  );
}
