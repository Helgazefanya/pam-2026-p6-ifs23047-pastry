// test/unit/theme_notifier_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// Perbaikan: Menggunakan snake_case untuk package name
import 'package:pam_2026_p6_ifs23047_pastry/core/theme/theme_notifier.dart';

void main() {
  group('ThemeNotifier (Pastry App Theme)', () {
    late ThemeNotifier notifier;

    setUp(() {
      // Buat instance baru sebelum setiap test
      // Default awal aplikasi pastry adalah Light Mode
      notifier = ThemeNotifier(initial: ThemeMode.light);
    });

    tearDown(() {
      notifier.dispose();
    });

    test('nilai awal sesuai parameter initial (Light Mode)', () {
      expect(notifier.value, equals(ThemeMode.light));
      expect(notifier.isDark, isFalse);
    });

    test('isDark mengembalikan true saat mode diatur ke dark (Espresso)', () {
      notifier.setMode(ThemeMode.dark);
      expect(notifier.isDark, isTrue);
    });

    test('isDark mengembalikan false saat mode diatur ke light (Butter)', () {
      notifier.setMode(ThemeMode.light);
      expect(notifier.isDark, isFalse);
    });

    test('toggle dari light ke dark bekerja dengan benar', () {
      // Pastikan mulai dari light
      notifier.setMode(ThemeMode.light);
      notifier.toggle();
      expect(notifier.value, equals(ThemeMode.dark));
    });

    test('toggle dari dark kembali ke light bekerja dengan benar', () {
      notifier.setMode(ThemeMode.dark);
      notifier.toggle();
      expect(notifier.value, equals(ThemeMode.light));
    });

    test('toggle dua kali kembali ke posisi awal', () {
      notifier.setMode(ThemeMode.light);
      notifier.toggle(); // Ke Dark
      notifier.toggle(); // Kembali ke Light
      expect(notifier.value, equals(ThemeMode.light));
    });

    test('setMode mengubah value secara eksplisit', () {
      notifier.setMode(ThemeMode.dark);
      expect(notifier.value, equals(ThemeMode.dark));

      notifier.setMode(ThemeMode.light);
      expect(notifier.value, equals(ThemeMode.light));

      notifier.setMode(ThemeMode.system);
      expect(notifier.value, equals(ThemeMode.system));
    });

    test('notifier memanggil listener (rebuild UI) saat value berubah', () {
      int callCount = 0;
      notifier.addListener(() => callCount++);

      notifier.toggle(); // +1
      notifier.setMode(ThemeMode.system); // +1

      // Memanggil setMode dengan nilai yang sama tidak boleh menambah callCount
      notifier.setMode(ThemeMode.system);

      expect(callCount, equals(2));
    });
  });
}
