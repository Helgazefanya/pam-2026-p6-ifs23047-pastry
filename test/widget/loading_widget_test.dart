// test/widget/loading_widget_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// Perbaikan: Menggunakan snake_case untuk package name
import 'package:pam_2026_p6_ifs23047_pastry/shared/widgets/loading_widget.dart';

void main() {
  group('LoadingWidget (Pastry Theme)', () {
    testWidgets('merender tanpa error', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: LoadingWidget()),
        ),
      );

      // Verifikasi widget ada di tree
      expect(find.byType(LoadingWidget), findsOneWidget);
    });

    testWidgets('menampilkan Stack sebagai container animasi ripple', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: LoadingWidget()),
        ),
      );

      // Loading pastry menggunakan Stack untuk menumpuk ripple dan logo
      expect(find.byType(Stack), findsWidgets);
    });

    testWidgets('menampilkan RotationTransition untuk efek adonan/aroma', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: LoadingWidget()),
        ),
      );

      // Memastikan ada widget rotasi yang membungkus logo pastry
      expect(find.byType(RotationTransition), findsOneWidget);
    });

    testWidgets('mencoba merender gambar logo pastry', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: LoadingWidget()),
        ),
      );

      // Mencari widget Image (img_croissant.png)
      expect(find.byType(Image), findsOneWidget);
    });

    testWidgets('menampilkan ikon bakery sebagai cadangan jika gambar gagal', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: LoadingWidget()),
        ),
      );

      // Pada unit test, Image.asset biasanya memicu errorBuilder
      // sehingga kita bisa memverifikasi keberadaan ikon cadangan
      await tester.pump();
      expect(find.byIcon(Icons.bakery_dining), findsWidgets);
    });

    testWidgets('widget berada di posisi tengah layar', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: LoadingWidget()),
        ),
      );

      expect(find.byType(Center), findsWidgets);
    });
  });
}
