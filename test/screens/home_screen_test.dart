// test/widget/screens/home_screen_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
// Perbaikan: Gunakan snake_case sesuai nama paket yang baru
import 'package:pam_2026_p6_ifs23047_pastry/core/theme/app_theme.dart';
import 'package:pam_2026_p6_ifs23047_pastry/core/theme/theme_notifier.dart';
import 'package:pam_2026_p6_ifs23047_pastry/features/home/home_screen.dart';

Widget buildHomeTest() {
  final notifier = ThemeNotifier(initial: ThemeMode.light);
  final router = GoRouter(routes: [
    GoRoute(path: '/', builder: (_, __) => const HomeScreen()),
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
  group('HomeScreen (Pastry Theme)', () {
    testWidgets('merender tanpa error', (tester) async {
      await tester.pumpWidget(buildHomeTest());
      await tester.pumpAndSettle();

      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets('menampilkan judul "Pastry Shop" di AppBar', (tester) async {
      await tester.pumpWidget(buildHomeTest());
      await tester.pumpAndSettle();

      // Sesuai dengan TopAppBar di HomeScreen yang baru
      expect(find.text('Pastry Shop'), findsOneWidget);
    });

    testWidgets('menampilkan teks "Delicious Pastry"', (tester) async {
      await tester.pumpWidget(buildHomeTest());
      await tester.pumpAndSettle();

      // Sesuai dengan Banner di HomeScreen yang baru
      expect(find.textContaining('Delicious Pastry'), findsOneWidget);
    });

    testWidgets('menampilkan minimal satu Card', (tester) async {
      await tester.pumpWidget(buildHomeTest());
      await tester.pumpAndSettle();

      expect(find.byType(Card), findsWidgets);
    });

    testWidgets('menampilkan kategori dengan emoji pastry', (tester) async {
      await tester.pumpWidget(buildHomeTest());
      await tester.pumpAndSettle();

      // Cek keberadaan setidaknya satu emoji pastry (Croissant)
      expect(find.textContaining('🥐'), findsOneWidget);
    });

    testWidgets('tombol toggle light mode tersedia di AppBar', (tester) async {
      await tester.pumpWidget(buildHomeTest());
      await tester.pumpAndSettle();

      // Menggunakan ikon rounded sesuai perubahan di TopAppBarWidget
      expect(find.byIcon(Icons.light_mode_rounded), findsOneWidget);
    });
  });
}
