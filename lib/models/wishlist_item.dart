
class WishlistItem {
  final int? id;
  final String nama;
  final int harga;
  final int ikon;

  WishlistItem({
    this.id,
    required this.nama,
    required this.harga,
    required this.ikon,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'harga': harga,
      'ikon': ikon,
    };
  }

  factory WishlistItem.fromMap(Map<String, dynamic> map) {
    return WishlistItem(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      harga: map['harga'] as int,
      ikon: map['ikon'] as int,
    );
  }
}
