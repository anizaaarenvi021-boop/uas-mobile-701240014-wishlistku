import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const WishListKuApp());
}

class WishListKuApp extends StatelessWidget {
  const WishListKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WishListKu',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF66836F),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F4EC),
      ),
      home: const HomeScreen(),
    );
  }
}

// MODEL WISHLIST
class WishlistItem {
  final String nama;
  final int harga;
  final IconData ikon;

  const WishlistItem({
    required this.nama,
    required this.harga,
    required this.ikon,
  });
}

// HALAMAN UTAMA
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  // DATA AWAL
  final List<WishlistItem> daftarWishlist = [
    const WishlistItem(
      nama: 'Laptop',
      harga: 7000000,
      ikon: Icons.laptop,
    ),
    const WishlistItem(
      nama: 'Sepatu',
      harga: 350000,
      ikon: Icons.shopping_bag,
    ),
    const WishlistItem(
      nama: 'Tas',
      harga: 200000,
      ikon: Icons.backpack,
    ),
    const WishlistItem(
      nama: 'Handphone',
      harga: 3000000,
      ikon: Icons.phone_android,
    ),
  ];

  @override
  void initState() {
    super.initState();
    muatData();
  }

  // MEMUAT DATA
  Future<void> muatData() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('wishlist');

    if (data == null) return;

    final List hasil = jsonDecode(data);

    if (!mounted) return;

    setState(() {
      daftarWishlist.clear();

      for (final item in hasil) {
        daftarWishlist.add(
          WishlistItem(
            nama: item['nama'] as String,
            harga: (item['harga'] as num).toInt(),
           ikon: Icons.star,
          ),
        );
      }
    });
  }

  // MENYIMPAN DATA
  Future<void> simpanData() async {
    final prefs = await SharedPreferences.getInstance();

    final data = daftarWishlist.map((item) {
      return {
        'nama': item.nama,
        'harga': item.harga,
        'ikon': item.ikon.codePoint,
      };
    }).toList();

    await prefs.setString(
      'wishlist',
      jsonEncode(data),
    );
  }

  // FORMAT RUPIAH
  String formatRupiah(int angka) {
    final hasil = angka.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    );

    return 'Rp$hasil';
  }

  // TAMBAH WISHLIST
  Future<void> tambahWishlist() async {
    final itemBaru = await Navigator.push<WishlistItem>(
      context,
      MaterialPageRoute(
        builder: (context) => const TambahWishlistScreen(),
      ),
    );

    if (!mounted) return;

    if (itemBaru != null) {
      setState(() {
        daftarWishlist.add(itemBaru);
      });

      await simpanData();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Wishlist berhasil ditambahkan!'),
        ),
      );
    }
  }

  // EDIT WISHLIST
  Future<void> editWishlist(int index) async {
    final itemLama = daftarWishlist[index];

    final hasilEdit = await Navigator.push<WishlistItem>(
      context,
      MaterialPageRoute(
        builder: (context) => TambahWishlistScreen(
          itemEdit: itemLama,
        ),
      ),
    );

    if (!mounted) return;

    if (hasilEdit != null) {
      setState(() {
        daftarWishlist[index] = hasilEdit;
      });

      await simpanData();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Wishlist berhasil diperbarui!'),
        ),
      );
    }
  }

  // HAPUS WISHLIST
  Future<void> hapusWishlist(int index) async {
    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Wishlist?'),
        content: Text(
          'Yakin ingin menghapus ${daftarWishlist[index].nama}?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext, false);
            },
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext, true);
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (!mounted || konfirmasi != true) return;

    setState(() {
      daftarWishlist.removeAt(index);
    });

    await simpanData();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Wishlist berhasil dihapus!'),
      ),
    );
  }

  // TAMPILAN UTAMA
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F4EC),
        title: const Text(
          'WishListKu',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF66836F),
          ),
        ),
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

            // TOTAL WISHLIST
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
                    '${daftarWishlist.length} Barang',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Text(
                    'Semangat mewujudkan keinginanmu!',
                    style: TextStyle(
                      color: Colors.white70,
                    ),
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

            // DAFTAR WISHLIST
            Expanded(
              child: daftarWishlist.isEmpty
                  ? const Center(
                      child: Text(
                        'Belum ada wishlist. Tekan tombol + untuk menambah.',
                      ),
                    )
                  : ListView.builder(
                      itemCount: daftarWishlist.length,
                      itemBuilder: (context, index) {
                        final item = daftarWishlist[index];

                        return Card(
                          color: Colors.white,
                          margin: const EdgeInsets.only(
                            bottom: 12,
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: const Color(0xFFE5EBDD),
                              child: Icon(
                                item.ikon,
                                color: const Color(0xFF66836F),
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

                            // TOMBOL EDIT DAN HAPUS
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Color(0xFF66836F),
                                  ),
                                  onPressed: () {
                                    editWishlist(index);
                                  },
                                ),

                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () {
                                    hapusWishlist(index);
                                  },
                                ),
                              ],
                            ),

                            // DETAIL WISHLIST
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (dialogContext) {
                                  return AlertDialog(
                                    title: Text(item.nama),
                                    content: Text(
                                      'Harga: ${formatRupiah(item.harga)}',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(dialogContext);
                                        },
                                        child: const Text('Tutup'),
                                      ),
                                    ],
                                  );
                                },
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

      // TOMBOL TAMBAH
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF66836F),
        foregroundColor: Colors.white,
        onPressed: tambahWishlist,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// HALAMAN TAMBAH DAN EDIT
class TambahWishlistScreen extends StatefulWidget {
  final WishlistItem? itemEdit;

  const TambahWishlistScreen({
    super.key,
    this.itemEdit,
  });

  @override
  State<TambahWishlistScreen> createState() =>
      _TambahWishlistScreenState();
}

class _TambahWishlistScreenState
    extends State<TambahWishlistScreen> {

  final TextEditingController namaController =
      TextEditingController();

  final TextEditingController hargaController =
      TextEditingController();

  // MENGISI DATA LAMA SAAT EDIT
  @override
  void initState() {
    super.initState();

    if (widget.itemEdit != null) {
      namaController.text = widget.itemEdit!.nama;
      hargaController.text =
          widget.itemEdit!.harga.toString();
    }
  }

  @override
  void dispose() {
    namaController.dispose();
    hargaController.dispose();
    super.dispose();
  }

  // SIMPAN WISHLIST
  void simpanWishlist() {
    final nama = namaController.text.trim();

    final harga = int.tryParse(
      hargaController.text.replaceAll(
        RegExp(r'[^0-9]'),
        '',
      ),
    ) ?? 0;

    if (nama.isEmpty || harga <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Isi nama barang dan harga dengan benar.',
          ),
        ),
      );
      return;
    }

    Navigator.pop(
      context,
      WishlistItem(
        nama: nama,
        harga: harga,
        ikon: widget.itemEdit?.ikon ?? Icons.star,
      ),
    );
  }

  // TAMPILAN TAMBAH DAN EDIT
  @override
  Widget build(BuildContext context) {
    final sedangEdit = widget.itemEdit != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          sedangEdit
              ? 'Edit Wishlist'
              : 'Tambah Wishlist',
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: namaController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Nama barang',
                hintText: 'Contoh: Jam tangan',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: hargaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Harga barang',
                hintText: 'Contoh: 500000',
                prefixText: 'Rp ',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF66836F),
                ),
                onPressed: simpanWishlist,
                child: Text(
                  sedangEdit
                      ? 'Simpan Perubahan'
                      : 'Simpan Wishlist',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}