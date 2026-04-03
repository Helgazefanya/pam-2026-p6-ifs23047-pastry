// test/unit/dummy_data_test.dart

import 'package:flutter_test/flutter_test.dart';
// Perbaikan: Gunakan snake_case untuk package name
import 'package:pam_2026_p6_ifs23047_pastry/data/dummy_data.dart';
import 'package:pam_2026_p6_ifs23047_pastry/data/models/pastry_model.dart';

void main() {
  group('DummyData.getPastryData() (Pastry Theme)', () {
    late List<PastryModel> pastries;

    setUp(() {
      pastries = DummyData.getPastryData();
    });

    test('mengembalikan list yang tidak kosong', () {
      expect(pastries, isNotEmpty);
    });

    test('mengembalikan minimal 10 menu pastry', () {
      expect(pastries.length, greaterThanOrEqualTo(10));
    });

    test('semua pastry memiliki nama yang tidak kosong', () {
      for (final pastry in pastries) {
        expect(pastry.nama, isNotEmpty,
            reason: 'Nama tidak boleh kosong untuk: ${pastry.nama}');
      }
    });

    test('semua pastry memiliki path gambar yang valid', () {
      for (final pastry in pastries) {
        expect(pastry.gambar, startsWith('assets/images/'),
            reason: 'Path gambar tidak valid untuk: ${pastry.nama}');
        expect(pastry.gambar, endsWith('.png'),
            reason: 'Gambar harus berformat .png untuk: ${pastry.nama}');
      }
    });

    test('semua pastry memiliki deskripsi dan kalori yang tidak kosong', () {
      for (final pastry in pastries) {
        expect(pastry.deskripsi, isNotEmpty,
            reason: 'Deskripsi kosong untuk: ${pastry.nama}');
        expect(pastry.kalori, isNotEmpty,
            reason: 'Informasi kalori kosong untuk: ${pastry.nama}');
      }
    });

    test('tidak ada nama pastry yang duplikat', () {
      final namaList = pastries.map((p) => p.nama).toList();
      final namaSet = namaList.toSet();
      expect(namaSet.length, equals(namaList.length),
          reason: 'Ditemukan nama pastry yang duplikat');
    });

    test('data "Croissant Butter" terdapat dalam list', () {
      final croissant = pastries.where((p) => p.nama == 'Croissant Butter').firstOrNull;
      expect(croissant, isNotNull);
      expect(croissant!.gambar, contains('croissant'));
    });

    test('filter pencarian berdasarkan nama "Croissant" bekerja dengan benar', () {
      final hasil = pastries
          .where((p) => p.nama.toLowerCase().contains('croissant'))
          .toList();
      // Croissant Butter & Almond Croissant
      expect(hasil.length, equals(2));
    });

    test('memanggil getPastryData dua kali menghasilkan data yang sama', () {
      final pastries2 = DummyData.getPastryData();
      expect(pastries.length, equals(pastries2.length));
      for (int i = 0; i < pastries.length; i++) {
        expect(pastries[i].nama, equals(pastries2[i].nama));
      }
    });
  });
}
