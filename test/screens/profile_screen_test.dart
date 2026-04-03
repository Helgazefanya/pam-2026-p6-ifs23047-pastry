// test/widget/screens/profile_screen_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
// Perbaikan: Menggunakan snake_case untuk package name
import 'package:pam_2026_p6_ifs23047_pastry/core/theme/app_theme.dart';
import 'package:pam_2026_p6_ifs23047_pastry/core/theme/theme_notifier.dart';
import 'package:pam_2026_p6_ifs23047_pastry/features/profile/profile_screen.dart';

Widget buildProfileTest() {
  final notifier = ThemeNotifier(initial: ThemeMode.light);
  final router = GoRouter(routes: [
    GoRoute(path: '/', builder: (_, __) => const ProfileScreen()),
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
  group('ProfileScreen (Pastry Theme)', () {
    testWidgets('merender tanpa error', (tester) async {
      await tester.pumpWidget(buildProfileTest());
      await tester.pumpAndSettle();

      expect(find.byType(ProfileScreen), findsOneWidget);
    });

    testWidgets('menampilkan judul "Profile" di AppBar', (tester) async {
      await tester.pumpWidget(buildProfileTest());
      await tester.pumpAndSettle();

      expect(find.text('Profile'), findsOneWidget);
    });

    testWidgets('menampilkan foto profil (CircleAvatar)', (tester) async {
      await tester.pumpWidget(buildProfileTest());
      await tester.pumpAndSettle();

      expect(find.byType(CircleAvatar), findsOneWidget);
    });

    testWidgets('menampilkan nama pemilik toko/pengguna', (tester) async {
      await tester.pumpWidget(buildProfileTest());
      await tester.pumpAndSettle();

      // Nama disesuaikan dengan data Anda
      expect(find.text('Helga Sipayung'), findsOneWidget);
    });

    testWidgets('menampilkan ID pengguna (NIM)', (tester) async {
      await tester.pumpWidget(buildProfileTest());
      await tester.pumpAndSettle();

      expect(find.text('ifs23047'), findsOneWidget);
    });

    testWidgets('menampilkan informasi "Tentang Saya" atau Deskripsi Toko', (tester) async {
      await tester.pumpWidget(buildProfileTest());
      await tester.pumpAndSettle();

      expect(find.text('Tentang Saya'), findsOneWidget);
    });

    testWidgets('halaman menggunakan scroll view untuk konten panjang', (tester) async {
      await tester.pumpWidget(buildProfileTest());
      await tester.pumpAndSettle();

      expect(find.byType(SingleChildScrollView), findsOneWidget);
    });
  });
}
