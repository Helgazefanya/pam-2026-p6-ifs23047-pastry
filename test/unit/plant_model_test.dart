// test/unit/pastry_model_test.dart

import 'package:flutter_test/flutter_test.dart';
// Perbaikan: Menggunakan snake_case untuk package name
import 'package:pam_2026_p6_ifs23047_pastry/data/models/pastry_model.dart';

void main() {
  group('PastryModel (Unit Test)', () {
    const pastry = PastryModel(
      nama: 'Croissant Butter',
      gambar: 'assets/images/img_croissant.png',
      deskripsi: 'Pastry renyah berlapis mentega.',
      bahanUtama: 'Tepung, mentega, ragi.',
      kalori: '231 kkal',
    );

    test('membuat objek dengan semua field yang benar', () {
      expect(pastry.nama, equals('Croissant Butter'));
      expect(pastry.gambar, equals('assets/images/img_croissant.png'));
      expect(pastry.deskripsi, equals('Pastry renyah berlapis mentega.'));
      expect(pastry.bahanUtama, equals('Tepung, mentega, ragi.'));
      expect(pastry.kalori, equals('231 kkal'));
    });

    test('copyWith mengubah hanya field yang diberikan', () {
      final updated = pastry.copyWith(nama: 'Almond Croissant');
      expect(updated.nama, equals('Almond Croissant'));
      // Field lain tetap sama
      expect(updated.gambar, equals(pastry.gambar));
      expect(updated.deskripsi, equals(pastry.deskripsi));
    });

    test('copyWith tanpa argumen menghasilkan objek yang identik secara nilai', () {
      final copy = pastry.copyWith();
      expect(copy.nama, equals(pastry.nama));
      expect(copy.gambar, equals(pastry.gambar));
      expect(copy.kalori, equals(pastry.kalori));
    });

    test('dua objek dengan nama sama dianggap equal (karena override operator ==)', () {
      const other = PastryModel(
        nama: 'Croissant Butter',
        gambar: 'assets/images/img_lain.png',
        deskripsi: 'Deskripsi berbeda.',
        bahanUtama: 'Bahan lain.',
        kalori: 'Kalori lain.',
      );
      expect(pastry, equals(other));
    });

    test('dua objek dengan nama berbeda tidak equal', () {
      const other = PastryModel(
        nama: 'Pain au Chocolat',
        gambar: 'assets/images/img_croissant.png',
        deskripsi: 'Pastry renyah berlapis mentega.',
        bahanUtama: 'Tepung, mentega, ragi.',
        kalori: '231 kkal',
      );
      expect(pastry, isNot(equals(other)));
    });

    test('hashCode konsisten dengan equality (berdasarkan nama)', () {
      const same = PastryModel(
        nama: 'Croissant Butter',
        gambar: 'assets/images/img_dummy.png',
        deskripsi: '-',
        bahanUtama: '-',
        kalori: '-',
      );
      expect(pastry.hashCode, equals(same.hashCode));
    });

    test('toString menampilkan nama pastry', () {
      expect(pastry.toString(), contains('Croissant Butter'));
    });
  });
}
