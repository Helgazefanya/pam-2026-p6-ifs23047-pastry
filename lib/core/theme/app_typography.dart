// lib/core/theme/app_typography.dart

import 'package:flutter/material.dart';

class AppTypography {
  AppTypography._();

  static const TextTheme textTheme = TextTheme(
    // Display: Digunakan untuk headline besar di banner promo
    displayLarge: TextStyle(fontSize: 57, fontWeight: FontWeight.bold, letterSpacing: -0.25),
    displayMedium: TextStyle(fontSize: 45, fontWeight: FontWeight.w600),
    displaySmall: TextStyle(fontSize: 36, fontWeight: FontWeight.w600),

    // Headline: Digunakan untuk judul kategori atau section utama
    headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
    headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),

    // Title: Digunakan untuk nama produk pastry di list atau detail
    titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: 0.5),
    titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, letterSpacing: 0.15),
    titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 0.1),

    // Body: Digunakan untuk deskripsi menu dan komposisi bahan
    bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, letterSpacing: 0.5, height: 1.4),
    bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, letterSpacing: 0.25, height: 1.4),
    bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, letterSpacing: 0.4),

    // Label: Digunakan untuk harga, kalori, atau badge status
    labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 0.1),
    labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 0.5),
    labelSmall: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, letterSpacing: 0.5),
  );
}
