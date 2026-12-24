import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/wishlist_item.dart';
import '../providers/wishlist_provider.dart';
import 'tambah_wishlist_screen.dart';
import 'detail_screen.dart';
import 'tentang_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WishlistProvider>().loadWishlist();
    });
  }

  String formatRupiah(int harga) {
    return 'Rp${harga.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]}.',
    )}';
  }

  Future<void> hapusWishlist(WishlistItem item) async {
    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Wishlist?'),
        content: Text('Yakin ingin menghapus ${item.nama}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (konfirmasi == true && item.id != null && mounted) {
      await context.read<WishlistProvider>()
          .deleteWishlist(item.id!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WishlistProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F4EC),
     appBar: AppBar(
  backgroundColor: const Color(0xFFF6F4EC),
  title: const Text(
    'WishListKu',
    style: TextStyle(
      fontWeight: FontWeight.bold,
      color: Color(0xFF66836F),
    ),
  ),
  actions: [
    IconButton(
      icon: const Icon(
        Icons.info_outline,
        color: Color(0xFF66836F),
      ),
      tooltip: 'Tentang Aplikasi',
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const TentangScreen(),
          ),
        );
      },
    ),
  ],
),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Halo, Selamat Datang!',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Catat impianmu dan wujudkan satu per satu.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF66836F),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total Wishlist Saya',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${provider.wishlist.length} Barang',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'Semangat mewujudkan keinginanmu!',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),
            const Text(
              'Daftar Keinginan',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),

            Expanded(
              child: provider.isLoading
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : provider.error != null
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(provider.error!),
                              ElevatedButton(
                                onPressed: provider.loadWishlist,
                                child: const Text('Coba Lagi'),
                              ),
                            ],
                          ),
                        )
                      : provider.wishlist.isEmpty
                          ? const Center(
                              child: Text(
                                'Belum ada wishlist.\n'
                                'Tekan tombol + untuk menambah.',
                                textAlign: TextAlign.center,
                              ),
                            )
                          : ListView.builder(
                              itemCount: provider.wishlist.length,
                              itemBuilder: (context, index) {
                                final item =
                                    provider.wishlist[index];

                                return Card(
                                  color: Colors.white,
                                  margin: const EdgeInsets.only(
                                    bottom: 12,
                                  ),
                                  child: ListTile(
                                    leading: const CircleAvatar(
                                      backgroundColor:
                                          Color(0xFFE5EBDD),
                                      child: Icon(
                                        Icons.shopping_bag,
                                        color: Color(0xFF66836F),
                                      ),
                                    ),
                                    title: Text(
                                      item.nama,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    subtitle: Text(
                                      formatRupiah(item.harga),
                                    ),
                                   trailing: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    IconButton(
      icon: const Icon(
        Icons.edit,
        color: Color(0xFF66836F),
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TambahWishlistScreen(item: item),
          ),
        );
      },
    ),
    IconButton(
      icon: const Icon(
        Icons.delete,
        color: Colors.red,
      ),
      onPressed: () => hapusWishlist(item),
    ),
  ],
),
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              DetailScreen(item: item),
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF66836F),
        foregroundColor: Colors.white,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const TambahWishlistScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
