// test/widget/bottom_nav_widget_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
// Perbaikan: Menggunakan snake_case untuk package name
import 'package:pam_2026_p6_ifs23047_pastry/core/theme/app_theme.dart';
import 'package:pam_2026_p6_ifs23047_pastry/core/theme/theme_notifier.dart';
import 'package:pam_2026_p6_ifs23047_pastry/shared/widgets/bottom_nav_widget.dart';

Widget buildNavTestApp(String initialRoute) {
  final notifier = ThemeNotifier(initial: ThemeMode.light);
  final router = GoRouter(
    initialLocation: initialRoute,
    routes: [
      ShellRoute(
        builder: (context, state, child) =>
            Scaffold(body: child, bottomNavigationBar: BottomNavWidget(child: child)),
        routes: [
          GoRoute(path: '/', builder: (_, __) => const SizedBox(key: Key('home'))),
          // Perbaikan: Ganti /plants menjadi /pastry
          GoRoute(path: '/pastry', builder: (_, __) => const SizedBox(key: Key('pastry'))),
          GoRoute(path: '/profile', builder: (_, __) => const SizedBox(key: Key('profile'))),
        ],
      ),
    ],
  );

  return ThemeProvider(
    notifier: notifier,
    child: MaterialApp.router(
      theme: AppTheme.lightTheme,
      routerConfig: router,
    ),
  );
}

void main() {
  group('BottomNavWidget (Pastry App)', () {
    testWidgets('merender tiga item navigasi utama', (tester) async {
      await tester.pumpWidget(buildNavTestApp('/'));
      await tester.pumpAndSettle();

      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Pastry'), findsOneWidget); // Mengganti Plants
      expect(find.text('Profile'), findsOneWidget);
    });

    testWidgets('menampilkan ikon home aktif di halaman home', (tester) async {
      await tester.pumpWidget(buildNavTestApp('/'));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.home), findsOneWidget);
    });

    testWidgets('menekan Pastry menavigasi ke halaman Katalog Pastry', (tester) async {
      await tester.pumpWidget(buildNavTestApp('/'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Pastry'));
      await tester.pumpAndSettle();

      // Halaman pastry dirender sesuai key baru
      expect(find.byKey(const Key('pastry')), findsOneWidget);
    });

    testWidgets('menampilkan ikon bakery_dining aktif saat di halaman Pastry', (tester) async {
      await tester.pumpWidget(buildNavTestApp('/pastry'));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.bakery_dining), findsOneWidget);
    });

    testWidgets('menekan Profile menavigasi ke halaman Profile', (tester) async {
      await tester.pumpWidget(buildNavTestApp('/'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('profile')), findsOneWidget);
    });

    testWidgets('menampilkan NavigationBar sebagai komponen dasar', (tester) async {
      await tester.pumpWidget(buildNavTestApp('/'));
      await tester.pumpAndSettle();

      expect(find.byType(NavigationBar), findsOneWidget);
    });
  });
}
