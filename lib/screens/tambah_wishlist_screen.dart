
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/wishlist_item.dart';
import '../providers/wishlist_provider.dart';

class TambahWishlistScreen extends StatefulWidget {
  final WishlistItem? item;

  const TambahWishlistScreen({super.key, this.item});

  @override
  State<TambahWishlistScreen> createState() =>
      _TambahWishlistScreenState();
}

class _TambahWishlistScreenState
    extends State<TambahWishlistScreen> {
  final namaController = TextEditingController();
  final hargaController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  bool isSaving = false;

  @override
  void initState() {
    super.initState();

    if (widget.item != null) {
      namaController.text = widget.item!.nama;
      hargaController.text = widget.item!.harga.toString();
    }
  }

  @override
  void dispose() {
    namaController.dispose();
    hargaController.dispose();
    super.dispose();
  }

  Future<void> simpanWishlist() async {
    if (!formKey.currentState!.validate()) return;

    setState(() {
      isSaving = true;
    });

    try {
      final item = WishlistItem(
        id: widget.item?.id,
        nama: namaController.text.trim(),
        harga: int.parse(hargaController.text),
        ikon: widget.item?.ikon ?? Icons.shopping_bag.codePoint,
      );

      if (widget.item == null) {
        await context.read<WishlistProvider>().addWishlist(item);
      } else {
        await context.read<WishlistProvider>().updateWishlist(item);
      }

      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Gagal menyimpan wishlist.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final sedangEdit = widget.item != null;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F4EC),
      appBar: AppBar(
        title: Text(sedangEdit ? 'Edit Wishlist' : 'Tambah Wishlist'),
        backgroundColor: const Color(0xFF66836F),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Barang',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.shopping_bag),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama barang harus diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),
              TextFormField(
                controller: hargaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Harga Barang',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.money),
                ),
                validator: (value) {
                  final harga = int.tryParse(value ?? '');
                  if (harga == null || harga <= 0) {
                    return 'Masukkan harga yang benar';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isSaving ? null : simpanWishlist,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF66836F),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(15),
                  ),
                  child: isSaving
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : Text(
                          sedangEdit
                              ? 'Simpan Perubahan'
                              : 'Simpan Wishlist',
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
