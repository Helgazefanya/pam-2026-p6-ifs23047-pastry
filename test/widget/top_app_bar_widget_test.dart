// test/widget/top_app_bar_widget_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
// Perbaikan: Menggunakan snake_case untuk package name
import 'package:pam_2026_p6_ifs23047_pastry/core/theme/app_theme.dart';
import 'package:pam_2026_p6_ifs23047_pastry/core/theme/theme_notifier.dart';
import 'package:pam_2026_p6_ifs23047_pastry/shared/widgets/top_app_bar_widget.dart';

/// Helper untuk membungkus widget dengan semua provider yang dibutuhkan
Widget buildTestApp({required Widget child}) {
  final notifier = ThemeNotifier(initial: ThemeMode.light);
  final router = GoRouter(routes: [
    GoRoute(path: '/', builder: (_, __) => child),
  ]);

  return ThemeProvider(
    notifier: notifier,
    child: MaterialApp.router(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      routerConfig: router,
    ),
  );
}

void main() {
  group('TopAppBarWidget (Pastry Theme)', () {
    testWidgets('menampilkan judul pastry dengan benar', (tester) async {
      await tester.pumpWidget(buildTestApp(
        child: const Scaffold(
          appBar: TopAppBarWidget(title: 'Pastry Shop'),
          body: SizedBox(),
        ),
      ));

      expect(find.text('Pastry Shop'), findsOneWidget);
    });

    testWidgets('tidak menampilkan tombol back secara default di halaman utama', (tester) async {
      await tester.pumpWidget(buildTestApp(
        child: const Scaffold(
          appBar: TopAppBarWidget(title: 'Home'),
          body: SizedBox(),
        ),
      ));

      expect(find.byIcon(Icons.arrow_back_ios_new), findsNothing);
    });

    testWidgets('menampilkan tombol back modern saat showBackButton = true',
            (tester) async {
          await tester.pumpWidget(buildTestApp(
            child: const Scaffold(
              appBar: TopAppBarWidget(title: 'Detail Menu', showBackButton: true),
              body: SizedBox(),
            ),
          ));

          // Menggunakan arrow_back_ios_new sesuai perubahan di widget asli
          expect(find.byIcon(Icons.arrow_back_ios_new), findsOneWidget);
        });

    testWidgets('menampilkan tombol toggle light mode (rounded)', (tester) async {
      await tester.pumpWidget(buildTestApp(
        child: const Scaffold(
          appBar: TopAppBarWidget(title: 'Home'),
          body: SizedBox(),
        ),
      ));

      // Versi pastry menggunakan Icons.light_mode_rounded
      expect(find.byIcon(Icons.light_mode_rounded), findsOneWidget);
    });

    testWidgets('tombol toggle mengubah ikon ke dark_mode saat ditekan', (tester) async {
      await tester.pumpWidget(buildTestApp(
        child: const Scaffold(
          appBar: TopAppBarWidget(title: 'Home'),
          body: SizedBox(),
        ),
      ));

      // Awalnya light mode
      expect(find.byIcon(Icons.light_mode_rounded), findsOneWidget);

      // Tekan toggle
      await tester.tap(find.byIcon(Icons.light_mode_rounded));
      await tester.pumpAndSettle();

      // Berubah ke dark mode rounded
      expect(find.byIcon(Icons.dark_mode_rounded), findsOneWidget);
    });

    testWidgets('menampilkan tombol search rounded saat withSearch = true',
            (tester) async {
          await tester.pumpWidget(buildTestApp(
            child: const Scaffold(
              appBar: TopAppBarWidget(title: 'Katalog', withSearch: true),
              body: SizedBox(),
            ),
          ));

          expect(find.byIcon(Icons.search_rounded), findsOneWidget);
        });

    testWidgets('menekan tombol search menampilkan TextField dan tombol close', (tester) async {
      await tester.pumpWidget(buildTestApp(
        child: const Scaffold(
          appBar: TopAppBarWidget(title: 'Katalog', withSearch: true),
          body: SizedBox(),
        ),
      ));

      await tester.tap(find.byIcon(Icons.search_rounded));
      await tester.pumpAndSettle();

      expect(find.byType(TextField), findsOneWidget);
      expect(find.byIcon(Icons.close_rounded), findsOneWidget);
    });

    testWidgets('menekan tombol close menutup search dan mereset query',
            (tester) async {
          String query = '';

          await tester.pumpWidget(buildTestApp(
            child: Scaffold(
              appBar: TopAppBarWidget(
                title: 'Katalog',
                withSearch: true,
                onSearchQueryChange: (q) => query = q,
              ),
              body: const SizedBox(),
            ),
          ));

          // Buka search
          await tester.tap(find.byIcon(Icons.search_rounded));
          await tester.pumpAndSettle();

          // Ketik menu pastry
          await tester.enterText(find.byType(TextField), 'croissant');
          await tester.pump();

          // Tutup search
          await tester.tap(find.byIcon(Icons.close_rounded));
          await tester.pumpAndSettle();

          // TextField hilang, query direset
          expect(find.byType(TextField), findsNothing);
          expect(query, equals(''));
        });

    testWidgets('tidak menampilkan fitur search di halaman yang tidak diizinkan',
            (tester) async {
          await tester.pumpWidget(buildTestApp(
            child: const Scaffold(
              appBar: TopAppBarWidget(title: 'Profile'),
              body: SizedBox(),
            ),
          ));

          expect(find.byIcon(Icons.search_rounded), findsNothing);
        });
  });
}
