// test/widget/screens/pastry_screen_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
// Menggunakan snake_case untuk package name
import 'package:pam_2026_p6_ifs23047_pastry/core/theme/app_theme.dart';
import 'package:pam_2026_p6_ifs23047_pastry/core/theme/theme_notifier.dart';
import 'package:pam_2026_p6_ifs23047_pastry/data/dummy_data.dart';
import 'package:pam_2026_p6_ifs23047_pastry/features/pastry/pastry_screen.dart';

Widget buildPastryTest() {
  final notifier = ThemeNotifier(initial: ThemeMode.light);
  final router = GoRouter(routes: [
    GoRoute(path: '/', builder: (_, _) => const PastryScreen()),
    GoRoute(path: '/pastry/:name', builder: (_, _) => const SizedBox()),
  ]);

  return ThemeProvider(
    notifier: notifier,
    child: MaterialApp.router(
      theme: AppTheme.lightTheme,
      routerConfig: router,
    ),
  );
}

void main() {
  group('PastryScreen (Widget Test)', () {
    testWidgets('merender tanpa error', (tester) async {
      await tester.pumpWidget(buildPastryTest());
      await tester.pumpAndSettle();

      expect(find.byType(PastryScreen), findsOneWidget);
    });

    testWidgets('menampilkan judul "Katalog Pastry" di AppBar', (tester) async {
      await tester.pumpWidget(buildPastryTest());
      await tester.pumpAndSettle();

      expect(find.text('Katalog Pastry'), findsOneWidget);
    });

    testWidgets('menampilkan tombol search rounded di AppBar', (tester) async {
      await tester.pumpWidget(buildPastryTest());
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.search_rounded), findsOneWidget);
    });

    testWidgets('menampilkan data pastry dari DummyData', (tester) async {
      await tester.pumpWidget(buildPastryTest());
      await tester.pumpAndSettle();

      final pastries = DummyData.getPastryData();
      // Cek nama pastry pertama (Croissant Butter) tampil
      expect(find.text(pastries.first.nama), findsOneWidget);
    });

    testWidgets('menampilkan list menggunakan ListView', (tester) async {
      await tester.pumpWidget(buildPastryTest());
      await tester.pumpAndSettle();

      expect(find.byType(ListView), findsOneWidget);
    });

    testWidgets('fungsi search memfilter pastry berdasarkan nama',
            (tester) async {
          await tester.pumpWidget(buildPastryTest());
          await tester.pumpAndSettle();

          // Buka search
          await tester.tap(find.byIcon(Icons.search_rounded));
          await tester.pumpAndSettle();

          // Ketik query pencarian
          await tester.enterText(find.byType(TextField), 'Apple');
          await tester.pumpAndSettle();

          // Hanya Apple Strudel yang tampil
          expect(find.text('Apple Strudel'), findsOneWidget);
          expect(find.text('Croissant Butter'), findsNothing);
        });

    testWidgets('menampilkan pesan saat tidak ada hasil pencarian',
            (tester) async {
          await tester.pumpWidget(buildPastryTest());
          await tester.pumpAndSettle();

          await tester.tap(find.byIcon(Icons.search_rounded));
          await tester.pumpAndSettle();

          // Query acak
          await tester.enterText(find.byType(TextField), 'mie ayam');
          await tester.pumpAndSettle();

          expect(find.text('Pastry tidak ditemukan!'), findsOneWidget);
        });

    testWidgets('menutup search mereset daftar pastry', (tester) async {
      await tester.pumpWidget(buildPastryTest());
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.search_rounded));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'Apple');
      await tester.pumpAndSettle();

      // Klik tombol close
      await tester.tap(find.byIcon(Icons.close_rounded));
      await tester.pumpAndSettle();

      // Pastikan data awal kembali muncul (cek data terakhir di list)
      final lastItem = DummyData.getPastryData().last.nama;
      await tester.scrollUntilVisible(find.text(lastItem), 500);

      expect(find.text(lastItem), findsOneWidget);
    });
  });
}
