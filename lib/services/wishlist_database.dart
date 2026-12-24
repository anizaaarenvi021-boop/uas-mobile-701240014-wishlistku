
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/wishlist_item.dart';

class WishlistDatabase {
  static final WishlistDatabase instance = WishlistDatabase._init();

  static Database? _database;

  WishlistDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('wishlistku.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE wishlist (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nama TEXT NOT NULL,
            harga INTEGER NOT NULL,
            ikon INTEGER NOT NULL
          )
        ''');
      },
    );
  }

  Future<int> insert(WishlistItem item) async {
    final db = await database;
    return await db.insert('wishlist', item.toMap());
  }

  Future<List<WishlistItem>> getAll() async {
    final db = await database;
    final result = await db.query('wishlist', orderBy: 'id DESC');

    return result.map((map) => WishlistItem.fromMap(map)).toList();
  }

  Future<int> update(WishlistItem item) async {
    final db = await database;
    return await db.update(
      'wishlist',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await database;
    return await db.delete(
      'wishlist',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
