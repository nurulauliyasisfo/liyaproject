import 'package:flutter/material.dart';

class Item {
  final String id, name, category, desc;
  final int price; // harga per hari
  final int stock;
  final IconData icon;
  const Item(this.id, this.name, this.category, this.price, this.stock,
      this.icon, this.desc);

  // Foto barang: assets/images/<id>.jpg (contoh: assets/images/t1.jpg)
  String get image => 'assets/images/$id.jpg';
}

const categories = <String, IconData>{
  'Tenda': Icons.cabin,
  'Carrier': Icons.backpack,
  'Perlengkapan': Icons.hiking,
};

const items = <Item>[
  Item('t1', 'Tenda Dome 2 Orang', 'Tenda', 35000, 6, Icons.cabin,
      'Tenda double layer untuk 2 orang. Tahan angin dan hujan ringan.\n\n'
      'Kapasitas: 2 orang\n'
      'Berat: ±2,5 kg\n'
      'Bahan: polyester, flysheet waterproof\n'
      'Isi paket: tenda, flysheet, frame, pasak, tali\n'
      'Kondisi: dicek dan dibersihkan sebelum disewa'),
  Item('t2', 'Tenda Dome 4 Orang', 'Tenda', 60000, 4, Icons.cabin,
      'Tenda berkapasitas 4 orang dengan ruang barang yang luas.\n\n'
      'Kapasitas: 4 orang\n'
      'Berat: ±4,5 kg\n'
      'Bahan: polyester, flysheet waterproof\n'
      'Isi paket: tenda, flysheet, frame, pasak, tali\n'
      'Kondisi: dicek dan dibersihkan sebelum disewa'),
  Item('t3', 'Tenda Ultralight', 'Tenda', 50000, 3, Icons.cabin,
      'Ringan dan mudah dipasang, ideal untuk pendakian jauh.\n\n'
      'Kapasitas: 2 orang\n'
      'Berat: ±1,5 kg\n'
      'Bahan: nylon ripstop\n'
      'Isi paket: tenda, flysheet, frame, pasak\n'
      'Kondisi: dicek dan dibersihkan sebelum disewa'),
  Item('c1', 'Carrier 60L', 'Carrier', 30000, 8, Icons.backpack,
      'Carrier 60 liter dengan back system nyaman dan rain cover.\n\n'
      'Kapasitas: 60 liter\n'
      'Berat: ±1,8 kg\n'
      'Bahan: nylon tahan sobek\n'
      'Isi paket: carrier, rain cover\n'
      'Kondisi: dicek dan dibersihkan sebelum disewa'),
  Item('c2', 'Carrier 45L', 'Carrier', 25000, 7, Icons.backpack,
      'Carrier 45 liter untuk pendakian 2–3 hari.\n\n'
      'Kapasitas: 45 liter\n'
      'Berat: ±1,5 kg\n'
      'Bahan: nylon tahan sobek\n'
      'Isi paket: carrier, rain cover\n'
      'Kondisi: dicek dan dibersihkan sebelum disewa'),
  Item('c3', 'Daypack 25L', 'Carrier', 15000, 10, Icons.backpack,
      'Tas harian untuk tektok atau membawa barang ringan.\n\n'
      'Kapasitas: 25 liter\n'
      'Berat: ±0,7 kg\n'
      'Bahan: nylon ringan\n'
      'Isi paket: daypack\n'
      'Kondisi: dicek dan dibersihkan sebelum disewa'),
  Item('p1', 'Sleeping Bag', 'Perlengkapan', 20000, 12, Icons.bed,
      'Sleeping bag hangat untuk suhu dingin pegunungan.\n\n'
      'Suhu nyaman: ±10°C ke atas\n'
      'Berat: ±1 kg\n'
      'Bahan: dacron lembut\n'
      'Isi paket: sleeping bag, sarung penyimpan\n'
      'Kondisi: dicuci setelah dipakai'),
  Item('p2', 'Matras Gulung', 'Perlengkapan', 10000, 15, Icons.hiking,
      'Matras gulung ringan sebagai alas tidur di tenda.\n\n'
      'Ukuran: ±180 × 50 cm\n'
      'Berat: ±0,4 kg\n'
      'Bahan: foam EVA\n'
      'Isi paket: matras\n'
      'Kondisi: dicek dan dibersihkan sebelum disewa'),
  Item('p3', 'Kompor Portable', 'Perlengkapan', 15000, 9, Icons.outdoor_grill,
      'Kompor gas portable, praktis dan hemat tempat.\n\n'
      'Bahan bakar: gas kaleng (tidak termasuk)\n'
      'Berat: ±0,3 kg\n'
      'Bahan: stainless steel\n'
      'Isi paket: kompor, box penyimpan\n'
      'Kondisi: diuji nyala sebelum disewa'),
  Item('p4', 'Headlamp', 'Perlengkapan', 10000, 14, Icons.flashlight_on,
      'Lampu kepala terang untuk jalur malam hari.\n\n'
      'Daya tahan: ±8 jam\n'
      'Berat: ±0,1 kg\n'
      'Baterai: AAA, sudah terpasang\n'
      'Isi paket: headlamp, tali kepala\n'
      'Kondisi: diuji nyala sebelum disewa'),
  Item('p5', 'Trekking Pole', 'Perlengkapan', 12000, 10, Icons.hiking,
      'Tongkat pendaki adjustable untuk menjaga keseimbangan.\n\n'
      'Tinggi: 65–135 cm (adjustable)\n'
      'Berat: ±0,25 kg per batang\n'
      'Bahan: aluminium\n'
      'Isi paket: 1 pasang (2 batang)\n'
      'Kondisi: dicek dan dibersihkan sebelum disewa'),
];