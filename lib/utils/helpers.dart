import 'package:flutter/material.dart';

// Format angka jadi rupiah, contoh: 35000 -> Rp 35.000
String rp(int v) {
  final s = v
      .toString()
      .replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]}.');
  return 'Rp $s';
}

// Layar lebar (>= 800 px) dianggap tampilan web
bool isWide(BuildContext c) => MediaQuery.of(c).size.width >= 800;