// test/integration/app_navigation_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// Perbaikan: Gunakan snake_case untuk package name
import 'package:pam_2026_p6_ifs23047_pastry/app.dart';

void main() {
  group('Navigasi Aplikasi Pastry (End-to-End)', () {
    testWidgets('aplikasi berjalan dan menampilkan HomeScreen', (tester) async {
      await tester.pumpWidget(const PastryApp());
      await tester.pumpAndSettle();

      // Halaman awal adalah Home (Pastry Shop sesuai TopAppBar)
      expect(find.text('Pastry Shop'), findsOneWidget);
    });

    testWidgets('navigasi dari Home ke Pastry via BottomNav', (tester) async {
      await tester.pumpWidget(const PastryApp());
      await tester.pumpAndSettle();

      // Tap Pastry di bottom nav
      await tester.tap(find.text('Pastry'));
      await tester.pumpAndSettle();

      // Halaman Katalog Pastry muncul
      expect(find.text('Katalog Pastry'), findsOneWidget);
      expect(find.byIcon(Icons.search_rounded), findsOneWidget);
    });

    testWidgets('navigasi dari Home ke Profile via BottomNav', (tester) async {
      await tester.pumpWidget(const PastryApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      // Sesuaikan dengan teks yang ada di ProfileScreen Anda nantinya
      expect(find.text('Profile'), findsWidgets);
    });

    testWidgets('toggle dark mode mengubah tema aplikasi', (tester) async {
      await tester.pumpWidget(const PastryApp());
      await tester.pumpAndSettle();

      // Awalnya light mode (menggunakan ikon rounded sesuai top_app_bar_widget)
      expect(find.byIcon(Icons.light_mode_rounded), findsOneWidget);

      // Toggle ke dark mode
      await tester.tap(find.byIcon(Icons.light_mode_rounded));
      await tester.pumpAndSettle();

      // Ikon berubah ke dark mode
      expect(find.byIcon(Icons.dark_mode_rounded), findsOneWidget);
    });

    testWidgets('toggle dark mode tetap aktif saat berpindah halaman',
            (tester) async {
          await tester.pumpWidget(const PastryApp());
          await tester.pumpAndSettle();

          // Aktifkan dark mode di Home
          await tester.tap(find.byIcon(Icons.light_mode_rounded));
          await tester.pumpAndSettle();

          // Pindah ke Pastry
          await tester.tap(find.text('Pastry'));
          await tester.pumpAndSettle();

          // Ikon tetap dark_mode
          expect(find.byIcon(Icons.dark_mode_rounded), findsOneWidget);
        });

    testWidgets('pencarian di halaman Pastry dapat menemukan menu',
            (tester) async {
          await tester.pumpWidget(const PastryApp());
          await tester.pumpAndSettle();

          // Navigasi ke Pastry
          await tester.tap(find.byKey(const Key('Pastry')));
          await tester.pumpAndSettle();

          // Buka search
          await tester.tap(find.byIcon(Icons.search_rounded));
          await tester.pumpAndSettle();

          // Ketik nama menu pastry dari DummyData
          await tester.enterText(find.byType(TextField), 'Croissant');
          await tester.pumpAndSettle();

          // Pastikan hasil pencarian tampil
          expect(
            find.descendant(
              of: find.byType(ListView),
              matching: find.textContaining('Croissant'),
            ),
            findsWidgets,
          );
        });

    testWidgets('navigasi kembali ke Home dari Pastry menggunakan BottomNav',
            (tester) async {
          await tester.pumpWidget(const PastryApp());
          await tester.pumpAndSettle();

          // Navigasi ke Pastry
          await tester.tap(find.byKey(const Key('Pastry')));
          await tester.pumpAndSettle();

          // Kembali ke Home
          await tester.tap(find.text('Home'));
          await tester.pumpAndSettle();

          // Banner Home ditampilkan
          expect(find.textContaining('Delicious Pastry'), findsOneWidget);
        });
  });
}
