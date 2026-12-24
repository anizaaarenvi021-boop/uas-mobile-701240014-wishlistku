
import 'package:flutter/material.dart';

class TentangScreen extends StatelessWidget {
  const TentangScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F4EC),
      appBar: AppBar(
        title: const Text('Tentang Aplikasi'),
        backgroundColor: const Color(0xFF66836F),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const CircleAvatar(
              radius: 55,
              backgroundColor: Color(0xFFE5EBDD),
              child: Icon(
                Icons.favorite,
                size: 60,
                color: Color(0xFF66836F),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'WishListKu',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: Color(0xFF66836F),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Catat impianmu dan wujudkan satu per satu.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            informasi(
              'Tentang Aplikasi',
              'WishListKu adalah aplikasi untuk mencatat '
                  'barang atau keinginan yang ingin dimiliki '
                  'beserta perkiraan harganya.',
            ),
            informasi(
              'Tujuan Aplikasi',
              'Membantu pengguna mengelola daftar keinginan '
                  'agar lebih teratur dan mudah dipantau.',
            ),
            informasi(
              'Fitur Aplikasi',
              'Tambah, lihat detail, edit, hapus, dan '
                  'menyimpan data wishlist.',
            ),
            informasi(
              'Pengembang',
              'Renvi Aniza\n'
                  'Program Studi Sistem Informasi\n'
                  'UIN Sulthan Thaha Saifuddin Jambi',
            ),
          ],
        ),
      ),
    );
  }

  Widget informasi(String judul, String isi) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        title: Text(
          judul,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF66836F),
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(isi),
        ),
      ),
    );
  }
}
