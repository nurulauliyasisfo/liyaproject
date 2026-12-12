import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text('Hubungi Kami',
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: kPrimaryDark)),
            const SizedBox(height: 12),
            const ListTile(
              leading: Icon(Icons.phone, color: kPrimary),
              title: Text('0853-8737-6459'),
            ),
            const ListTile(
              leading: Icon(Icons.email, color: kPrimary),
              title: Text('halo@gunungrent.id'),
            ),
            const ListTile(
              leading: Icon(Icons.location_on, color: kPrimary),
              title: Text('Basecamp GunungRent, Sulawesi Barat'),
            ),
            const SizedBox(height: 12),
            _field('Nama'),
            const SizedBox(height: 10),
            _field('Email'),
            const SizedBox(height: 10),
            _field('Pesan', lines: 4),
            const SizedBox(height: 14),
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: () =>
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text('Pesan terkirim, terima kasih!'),
                  backgroundColor: kPrimaryDark,
                )),
                child: const Text('Kirim Pesan'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(String label, {int lines = 1}) => TextField(
        maxLines: lines,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: kCard,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: kSoft),
          ),
        ),
      );
}