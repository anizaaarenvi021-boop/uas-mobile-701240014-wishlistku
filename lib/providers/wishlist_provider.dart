
import 'package:flutter/material.dart';
import '../models/wishlist_item.dart';
import '../services/wishlist_database.dart';

class WishlistProvider extends ChangeNotifier {
  final WishlistDatabase _database = WishlistDatabase.instance;

  List<WishlistItem> wishlist = [];
  bool isLoading = false;
  String? error;

  Future<void> loadWishlist() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      wishlist = await _database.getAll();
    } catch (e) {
      error = 'Gagal memuat data wishlist.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addWishlist(WishlistItem item) async {
    await _database.insert(item);
    await loadWishlist();
  }

  Future<void> updateWishlist(WishlistItem item) async {
    await _database.update(item);
    await loadWishlist();
  }

  Future<void> deleteWishlist(int id) async {
    await _database.delete(id);
    await loadWishlist();
  }
}
