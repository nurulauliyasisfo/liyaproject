import 'package:url_launcher/url_launcher.dart';
import '../models/cart.dart';
import 'helpers.dart';

// GANTI dengan nomor WhatsApp admin.
// Format: 62 + nomor tanpa angka 0 di depan. Contoh 0853-1234-5678 -> 6285312345678
const kAdminWa = '6281234567890';

// Menyusun isi pesan dari isi keranjang
String buildOrderMessage({required String name, required String pickupDate}) {
  final b = StringBuffer();
  b.writeln('Halo Admin GunungRent, saya ingin menyewa perlengkapan:');
  b.writeln();
  b.writeln('Nama: $name');
  b.writeln('Tanggal ambil: $pickupDate');
  b.writeln();
  var no = 1;
  for (final l in cart.lines.values) {
    b.writeln(
        '$no. ${l.item.name} - ${l.qty} unit x ${l.days} hari = ${rp(l.total)}');
    no++;
  }
  b.writeln();
  b.writeln('Total: ${rp(cart.total)}');
  b.writeln('Mohon konfirmasi ketersediaannya. Terima kasih.');
  return b.toString();
}

// Membuka WhatsApp dengan pesan yang sudah terisi
Future<bool> openWhatsApp(String message) async {
  final uri = Uri.parse(
      'https://wa.me/$kAdminWa?text=${Uri.encodeComponent(message)}');
  return launchUrl(uri, mode: LaunchMode.externalApplication);
}