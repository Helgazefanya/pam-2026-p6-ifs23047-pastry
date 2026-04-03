// lib/data/models/pastry_model.dart

/// Model data untuk Pastry
/// Menggunakan immutable class (best practice Flutter/Dart)
class PastryModel {
  const PastryModel({
    required this.nama,
    required this.gambar,
    required this.deskripsi,
    required this.bahanUtama,
    required this.kalori, // Menggantikan efek samping dengan informasi nutrisi/kalori
  });

  final String nama;
  final String gambar; // Path asset, contoh: 'assets/images/croissant.png'
  final String deskripsi;
  final String bahanUtama;
  final String kalori;

  /// Metode copyWith memudahkan pembuatan objek baru dengan data yang diubah sebagian
  PastryModel copyWith({
    String? nama,
    String? gambar,
    String? deskripsi,
    String? bahanUtama,
    String? kalori,
  }) {
    return PastryModel(
      nama: nama ?? this.nama,
      gambar: gambar ?? this.gambar,
      deskripsi: deskripsi ?? this.deskripsi,
      bahanUtama: bahanUtama ?? this.bahanUtama,
      kalori: kalori ?? this.kalori,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is PastryModel &&
              runtimeType == other.runtimeType &&
              nama == other.nama;

  @override
  int get hashCode => nama.hashCode;

  @override
  String toString() => 'PastryModel(nama: $nama)';
}
