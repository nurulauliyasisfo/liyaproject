import 'package:flutter/material.dart';
import '../models/cart.dart';
import '../theme/app_colors.dart';
import '../utils/helpers.dart';
import '../utils/whatsapp.dart';
import '../widgets/item_card.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: cart,
      builder: (context, _) {
        if (cart.lines.isEmpty) {
          return const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.shopping_bag_outlined, size: 72, color: kPrimary),
                SizedBox(height: 12),
                Text('Keranjang masih kosong',
                    style: TextStyle(color: kPrimaryDark, fontSize: 16)),
              ],
            ),
          );
        }
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text('Daftar Sewa',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: kPrimaryDark)),
                const SizedBox(height: 10),
                ...cart.lines.values.map((l) => Card(
                      color: kCard,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: const BorderSide(color: kSoft),
                      ),
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: SizedBox(
                            width: 48,
                            height: 48,
                            child: ItemPhoto(item: l.item, height: 48),
                          ),
                        ),
                        title: Text(l.item.name),
                        subtitle: Text('${l.qty} unit × ${l.days} hari'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(rp(l.total),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: kPrimaryDark)),
                            IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => cart.remove(l.item.id),
                            ),
                          ],
                        ),
                      ),
                    )),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: kSoft,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total Pembayaran'),
                        Text(rp(cart.total),
                            style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: kPrimaryDark)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.chat),
                        onPressed: () => _checkout(context),
                        label: const Text('Ajukan Peminjaman'),
                      ),
                    ),
                  ]),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Formulir nama + tanggal ambil, lalu buka WhatsApp admin
  void _checkout(BuildContext context) {
    final messenger = ScaffoldMessenger.of(context);
    final nameCtrl = TextEditingController();
    DateTime? pickup;
    String? error;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => AlertDialog(
          backgroundColor: kCard,
          title: const Text('Konfirmasi Peminjaman'),
          content: SizedBox(
            width: 360,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Total: ${rp(cart.total)}',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: kPrimaryDark)),
                const SizedBox(height: 14),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Nama penyewa',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  icon: const Icon(Icons.calendar_month),
                  label: Text(pickup == null
                      ? 'Pilih tanggal ambil'
                      : '${pickup!.day}/${pickup!.month}/${pickup!.year}'),
                  onPressed: () async {
                    final d = await showDatePicker(
                      context: ctx,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                    );
                    if (d != null) setS(() => pickup = d);
                  },
                ),
                if (error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(error!,
                        style: TextStyle(color: Colors.red.shade700)),
                  ),
                const SizedBox(height: 12),
                const Text(
                  'Pesanan akan dikirim ke admin lewat WhatsApp. '
                  'Ambil barang di basecamp dengan membawa KTP.',
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Batal')),
            ElevatedButton.icon(
              icon: const Icon(Icons.chat),
              label: const Text('Kirim via WhatsApp'),
              onPressed: () async {
                final name = nameCtrl.text.trim();
                if (name.isEmpty || pickup == null) {
                  setS(() => error = 'Isi nama dan pilih tanggal ambil dulu.');
                  return;
                }
                final msg = buildOrderMessage(
                  name: name,
                  pickupDate:
                      '${pickup!.day}/${pickup!.month}/${pickup!.year}',
                );
                Navigator.pop(ctx);
                final ok = await openWhatsApp(msg);
                if (ok) {
                  cart.clear();
                  messenger.showSnackBar(const SnackBar(
                    content: Text('Mengarahkan ke WhatsApp admin...'),
                    backgroundColor: kPrimaryDark,
                  ));
                } else {
                  messenger.showSnackBar(const SnackBar(
                    content: Text('Gagal membuka WhatsApp.'),
                    backgroundColor: kPrimaryDark,
                  ));
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}