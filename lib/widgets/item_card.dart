import 'package:flutter/material.dart';
import '../models/item.dart';
import '../models/cart.dart';
import '../theme/app_colors.dart';
import '../utils/helpers.dart';

// Foto barang. Kalau file foto belum ada, tampil ikon sebagai pengganti.
class ItemPhoto extends StatelessWidget {
  final Item item;
  final double height;
  const ItemPhoto({super.key, required this.item, required this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Image.asset(
        item.image,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          color: kSoft,
          child: Center(child: Icon(item.icon, size: 44, color: kPrimary)),
        ),
      ),
    );
  }
}

class ItemCard extends StatelessWidget {
  final Item item;
  const ItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: kCard,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: kSoft),
      ),
      child: InkWell(
        onTap: () => showDetail(context, item),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ItemPhoto(item: item, height: 115),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: kCard,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('Stok ${item.stock}',
                        style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: kPrimaryDark)),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: kPrimaryDark)),
                    const Spacer(),
                    Text('${rp(item.price)}/hari',
                        style: const TextStyle(
                            color: kPrimary,
                            fontWeight: FontWeight.bold,
                            fontSize: 15)),
                    const SizedBox(height: 6),
                    SizedBox(
                      width: double.infinity,
                      height: 34,
                      child: ElevatedButton(
                        onPressed: () => showDetail(context, item),
                        child: const Text('Sewa'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Panel detail barang: foto besar, pilih jumlah dan lama sewa
void showDetail(BuildContext context, Item item) {
  int qty = 1;
  int days = 1;
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: kCard,
    constraints: const BoxConstraints(maxWidth: 520),
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setS) => SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: ItemPhoto(item: item, height: 180),
            ),
            const SizedBox(height: 14),
            Text(item.name,
                style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: kPrimaryDark)),
            const SizedBox(height: 2),
            Text('${rp(item.price)}/hari  •  Stok ${item.stock}',
                style: const TextStyle(
                    color: kPrimary, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            Text(item.desc),
            const Divider(height: 28),
            _stepper('Jumlah', qty, 1, item.stock, (v) => setS(() => qty = v)),
            const SizedBox(height: 8),
            _stepper('Lama sewa (hari)', days, 1, 14,
                (v) => setS(() => days = v)),
            const Divider(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total'),
                Text(rp(item.price * qty * days),
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: kPrimaryDark)),
              ],
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Tambah ke Keranjang'),
                onPressed: () {
                  cart.add(item, qty, days);
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text('${item.name} ditambahkan'),
                    backgroundColor: kPrimaryDark,
                  ));
                },
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    ),
  );
}

Widget _stepper(
    String label, int value, int min, int max, ValueChanged<int> onChanged) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(label),
      Row(children: [
        IconButton.filledTonal(
          onPressed: value > min ? () => onChanged(value - 1) : null,
          icon: const Icon(Icons.remove),
        ),
        SizedBox(
          width: 40,
          child: Center(
            child: Text('$value',
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ),
        IconButton.filledTonal(
          onPressed: value < max ? () => onChanged(value + 1) : null,
          icon: const Icon(Icons.add),
        ),
      ]),
    ],
  );
}