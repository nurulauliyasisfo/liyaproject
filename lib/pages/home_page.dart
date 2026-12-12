import 'package:flutter/material.dart';
import '../models/item.dart';
import '../theme/app_colors.dart';
import '../utils/helpers.dart';
import '../widgets/ad_carousel.dart';
import '../widgets/item_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? selected;
  String query = '';

  // Membatasi lebar konten di layar lebar
  Widget _limit(Widget child) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: child,
        ),
      );

  // Judul bagian dengan garis aksen kuning
  Widget _title(String text) => Row(children: [
        Container(
          width: 5,
          height: 22,
          decoration: BoxDecoration(
            color: kAccent,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 8),
        Text(text,
            style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kPrimaryDark)),
      ]);

  @override
  Widget build(BuildContext context) {
    final wide = isWide(context);
    final pad = wide ? 24.0 : 16.0;
    final list = items
        .where((e) => selected == null || e.category == selected)
        .where((e) => e.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return SingleChildScrollView(
      child: Column(
        children: [
          // ===== Header ungu: sapaan + pencarian =====
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: kBar,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
            child: _limit(
              Padding(
                padding: EdgeInsets.fromLTRB(pad, 4, pad, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Halo, Pendaki!',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    const Text('Siap mendaki hari ini? Sewa perlengkapanmu di sini.',
                        style: TextStyle(color: Colors.white70)),
                    const SizedBox(height: 16),
                    TextField(
                      onChanged: (v) => setState(() => query = v),
                      decoration: InputDecoration(
                        hintText: 'Cari tenda, carrier, sleeping bag...',
                        prefixIcon:
                            const Icon(Icons.search, color: kPrimary),
                        filled: true,
                        fillColor: kCard,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ===== Isi halaman =====
          _limit(
            Padding(
              padding: EdgeInsets.all(pad),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Iklan / carousel
                  AdCarousel(height: wide ? 300 : 170),
                  const SizedBox(height: 24),

                  // 2. Tiga kotak kategori
                  _title('Kategori'),
                  const SizedBox(height: 12),
                  Row(
                    children: categories.entries.map((e) {
                      final active = selected == e.key;
                      final count =
                          items.where((i) => i.category == e.key).length;
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(18),
                            onTap: () => setState(
                                () => selected = active ? null : e.key),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: EdgeInsets.symmetric(
                                  vertical: wide ? 22 : 14),
                              decoration: BoxDecoration(
                                color: active ? kPrimary : kCard,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                    color: active ? kPrimary : kSoft,
                                    width: 2),
                              ),
                              child: Column(children: [
                                CircleAvatar(
                                  radius: wide ? 28 : 22,
                                  backgroundColor:
                                      active ? Colors.white24 : kSoft,
                                  child: Icon(e.value,
                                      size: wide ? 30 : 24,
                                      color:
                                          active ? Colors.white : kPrimary),
                                ),
                                const SizedBox(height: 8),
                                Text(e.key,
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: active
                                            ? Colors.white
                                            : kPrimaryDark)),
                                Text('$count barang',
                                    style: TextStyle(
                                        fontSize: 11,
                                        color: active
                                            ? Colors.white70
                                            : kPrimaryDark.withValues(alpha: 0.6))),
                              ]),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 28),

                  // 3. Daftar barang dengan foto
                  _title(selected ?? 'Semua Perlengkapan'),
                  const SizedBox(height: 12),
                  if (list.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(32),
                      child: Center(child: Text('Barang tidak ditemukan')),
                    )
                  else
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: list.length,
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 260,
                        mainAxisExtent: 285,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemBuilder: (_, i) => ItemCard(item: list[i]),
                    ),
                  const SizedBox(height: 28),

                  // 4. Cara menyewa
                  _title('Cara Menyewa'),
                  const SizedBox(height: 12),
                  _steps(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _steps() {
    const data = [
      (Icons.search, 'Pilih alat', 'Cari dan pilih perlengkapan'),
      (Icons.shopping_bag_outlined, 'Ke keranjang', 'Atur jumlah dan lama sewa'),
      (Icons.chat, 'Kirim WhatsApp', 'Admin konfirmasi pesananmu'),
    ];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kSoft, width: 2),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (int i = 0; i < data.length; i++)
            Expanded(
              child: Column(children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: kPrimary,
                  child: Icon(data[i].$1, color: Colors.white),
                ),
                const SizedBox(height: 8),
                Text('${i + 1}. ${data[i].$2}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: kPrimaryDark)),
                const SizedBox(height: 4),
                Text(data[i].$3,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 11)),
              ]),
            ),
        ],
      ),
    );
  }
}