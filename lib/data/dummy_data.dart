// lib/data/dummy_data.dart

import 'models/pastry_model.dart';

/// Kelas untuk menyimpan data statis (dummy) pastry
class DummyData {
  DummyData._();

  static List<PastryModel> getPastryData() {
    return const [
      PastryModel(
        nama: 'Croissant Butter',
        gambar: 'assets/images/img_croissant.png',
        deskripsi: 'Pastry klasik asal Prancis dengan lapisan yang renyah di luar dan lembut berongga di dalam.',
        bahanUtama: 'Tepung terigu, mentega berkualitas tinggi, ragi, dan susu.',
        kalori: '231 kkal per sajian',
      ),
      PastryModel(
        nama: 'Pain au Chocolat',
        gambar: 'assets/images/img_pain_au_chocolat.png',
        deskripsi: 'Varian pastry manis yang diisi dengan batangan cokelat hitam yang meleleh saat dipanggang.',
        bahanUtama: 'Adonan puff pastry, dark chocolate stick, dan olesan telur.',
        kalori: '280 kkal per sajian',
      ),
      PastryModel(
        nama: 'Cinnamon Roll',
        gambar: 'assets/images/img_cinnamon_roll.png',
        deskripsi: 'Roti gulung lembut dengan aroma kayu manis yang kuat dan lapisan cream cheese frosting di atasnya.',
        bahanUtama: 'Kayu manis bubuk, gula palem, mentega, dan tepung protein tinggi.',
        kalori: '350 kkal per sajian',
      ),
      PastryModel(
        nama: 'Danish Pastry Fruit',
        gambar: 'assets/images/img_danish_fruit.png',
        deskripsi: 'Pastry renyah dengan topping custard lembut dan buah-buahan segar seperti strawberry atau kiwi.',
        bahanUtama: 'Laminated dough, pastry cream, dan buah segar.',
        kalori: '210 kkal per sajian',
      ),
      PastryModel(
        nama: 'Almond Croissant',
        gambar: 'assets/images/img_almond_croissant.png',
        deskripsi: 'Croissant yang diisi dengan krim almond (frangipane) dan ditaburi irisan kacang almond renyah.',
        bahanUtama: 'Croissant, krim almond, dan almond slice.',
        kalori: '380 kkal per sajian',
      ),
      PastryModel(
        nama: 'Apple Strudel',
        gambar: 'assets/images/img_apple_strudel.png',
        deskripsi: 'Pastry berlapis tipis tradisional dengan isian potongan apel malang, kismis, dan kayu manis.',
        bahanUtama: 'Apel, kulit pastry tipis, gula, dan kismis.',
        kalori: '190 kkal per sajian',
      ),
      PastryModel(
        nama: 'Éclair Chocolate',
        gambar: 'assets/images/img_eclair.png',
        deskripsi: 'Pastry berbentuk lonjong yang terbuat dari adonan choux, diisi krim cokelat dan dicelup icing cokelat.',
        bahanUtama: 'Choux paste, cokelat ganache, dan krim kental.',
        kalori: '260 kkal per sajian',
      ),
      PastryModel(
        nama: 'Cheese Quiche',
        gambar: 'assets/images/img_quiche.png',
        deskripsi: 'Pastry gurih (savory) khas Prancis yang diisi dengan adonan telur, susu, dan keju melimpah.',
        bahanUtama: 'Shortcrust pastry, keju cheddar/parmesan, telur, dan krim.',
        kalori: '320 kkal per sajian',
      ),
      PastryModel(
        nama: 'Portuguese Egg Tart',
        gambar: 'assets/images/img_egg_tart.png',
        deskripsi: 'Tart mungil dengan kulit puff pastry yang sangat renyah dan isian custard telur yang lembut terbakar.',
        bahanUtama: 'Puff pastry, kuning telur, susu, dan karamel.',
        kalori: '150 kkal per sajian',
      ),
      PastryModel(
        nama: 'Beef Sausage Puff',
        gambar: 'assets/images/img_sausage_puff.png',
        deskripsi: 'Pastry gurih yang membungkus sosis sapi premium, cocok untuk camilan pengganjal lapar.',
        bahanUtama: 'Puff pastry, sosis sapi, dan sedikit saus mustard.',
        kalori: '290 kkal per sajian',
      ),
    ];
  }
}
