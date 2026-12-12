import 'package:flutter/material.dart';

class Ad {
  final String title, subtitle;
  final IconData icon;
  final List<Color> colors;
  const Ad(this.title, this.subtitle, this.icon, this.colors);
}

const ads = <Ad>[
  Ad('Diskon 20% Paket Tenda + Carrier', 'Khusus sewa akhir pekan ini',
      Icons.local_offer, [Color(0xFF8B6BD6), Color(0xFF5B3FA6)]),
  Ad('Sewa 3 Hari Gratis 1 Hari', 'Berlaku untuk semua perlengkapan',
      Icons.card_giftcard, [Color(0xFF7C5CC4), Color(0xFF4A3380)]),
  Ad('Open Trip Rinjani Bulan Ini', 'Bawa perlengkapan lengkap dari kami',
      Icons.landscape, [Color(0xFF6F52BA), Color(0xFF3F2C70)]),
];