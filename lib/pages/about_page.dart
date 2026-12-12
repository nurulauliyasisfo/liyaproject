import 'package:flutter/material.dart';
import '../models/item.dart';
import '../theme/app_colors.dart';
import '../utils/helpers.dart';
import '../widgets/item_card.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('Informasi Perlengkapan',
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: kPrimaryDark)),
            const SizedBox(height: 8),
            const Text(
              'Berikut semua perlengkapan mendaki yang bisa disewa di '
              'GunungRent, lengkap dengan harga sewa per hari dan stok '
              'yang tersedia.',
              style: TextStyle(height: 1.5),
            ),
            for (final cat in categories.keys) ...[
              const SizedBox(height: 20),
              _sectionTitle(cat),
              const SizedBox(height: 10),
              for (final item in items.where((i) => i.category == cat))
                _row(item),
            ],
          ],
        ),
      ),
    );
  }

  // Judul kategori dengan garis aksen kuning
  Widget _sectionTitle(String cat) => Row(children: [
        Container(
          width: 5,
          height: 22,
          decoration: BoxDecoration(
            color: kAccent,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 8),
        Icon(categories[cat], color: kPrimary, size: 22),
        const SizedBox(width: 6),
        Text(cat,
            style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kPrimaryDark)),
      ]);

  // Satu baris informasi barang
  Widget _row(Item item) => Card(
        color: kCard,
        elevation: 0,
        margin: const EdgeInsets.only(bottom: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: kSoft),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 72,
                  height: 72,
                  child: ItemPhoto(item: item, height: 72),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: kPrimaryDark)),
                    const SizedBox(height: 2),
                    Text('${rp(item.price)}/hari  •  Stok ${item.stock}',
                        style: const TextStyle(
                            color: kPrimary,
                            fontWeight: FontWeight.w600,
                            fontSize: 12)),
                    const SizedBox(height: 4),
                    Text(item.desc.split('\n').first,
                        style: const TextStyle(fontSize: 12, height: 1.4)),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
}